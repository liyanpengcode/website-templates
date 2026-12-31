#!/bin/bash
# =============================================================
# 一键部署脚本 — 首次服务器初始化 & 后续更新均可使用
# 用法: bash deploy.sh [setup|update|ssl|backup|rollback]
# =============================================================

set -e  # 遇到错误立即退出

# ── 颜色输出 ──────────────────────────────────────────────────
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; NC='\033[0m'
info()    { echo -e "${GREEN}[INFO]${NC} $1"; }
warn()    { echo -e "${YELLOW}[WARN]${NC} $1"; }
error()   { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

# ── 配置 ──────────────────────────────────────────────────────
APP_DIR="/opt/webtemplate"
REPO_URL="https://github.com/your-org/website-backend.git"
DOMAIN="yourdomain.com"
EMAIL="admin@yourdomain.com"

# ── 命令路由 ──────────────────────────────────────────────────
case "${1:-setup}" in
  setup)    cmd_setup ;;
  update)   cmd_update ;;
  ssl)      cmd_ssl ;;
  backup)   cmd_backup ;;
  rollback) cmd_rollback ;;
  *)        echo "用法: $0 [setup|update|ssl|backup|rollback]"; exit 1 ;;
esac

# ── 首次初始化 ────────────────────────────────────────────────
cmd_setup() {
  info "开始服务器初始化..."

  # 1. 安装依赖
  info "安装 Docker & Docker Compose..."
  apt-get update -q
  apt-get install -y curl git nginx certbot
  curl -fsSL https://get.docker.com | sh
  systemctl enable docker && systemctl start docker

  # 2. 克隆项目
  info "拉取代码..."
  mkdir -p $APP_DIR
  git clone $REPO_URL $APP_DIR || (cd $APP_DIR && git pull)
  cd $APP_DIR

  # 3. 创建 .env 文件
  if [ ! -f "$APP_DIR/.env" ]; then
    warn ".env 文件不存在，从模板创建..."
    cp .env.example .env

    # 自动生成安全密钥
    JWT_SECRET=$(openssl rand -base64 48)
    DB_PASSWORD=$(openssl rand -base64 24 | tr -dc 'a-zA-Z0-9' | head -c 20)
    DB_ROOT_PASSWORD=$(openssl rand -base64 24 | tr -dc 'a-zA-Z0-9' | head -c 20)

    sed -i "s/CHANGE_ME_JWT_SECRET/$JWT_SECRET/" .env
    sed -i "s/CHANGE_ME_DB_PASS/$DB_PASSWORD/" .env
    sed -i "s/CHANGE_ME_ROOT_PASS/$DB_ROOT_PASSWORD/" .env

    info "请编辑 .env 文件填写域名和邮件配置: nano $APP_DIR/.env"
  fi

  # 4. 创建必要目录
  mkdir -p uploads backups nginx/ssl

  # 5. 启动服务
  cmd_update

  # 6. 申请SSL
  cmd_ssl

  info "✅ 初始化完成！访问: https://$DOMAIN"
}

# ── 更新部署 ──────────────────────────────────────────────────
cmd_update() {
  info "开始更新部署..."
  cd $APP_DIR

  # 加载环境变量
  source .env

  # 拉取最新代码
  git pull origin main

  # 拉取最新镜像
  docker compose -f docker-compose.prod.yml pull

  # 滚动更新（先启动新容器，再停旧容器）
  docker compose -f docker-compose.prod.yml up -d --remove-orphans

  # 等待应用启动
  info "等待应用启动..."
  for i in {1..30}; do
    if curl -sf http://localhost:8080/api/health > /dev/null; then
      info "✅ 应用健康检查通过"
      break
    fi
    sleep 2
    if [ $i -eq 30 ]; then
      error "应用启动超时，执行回滚..."
      cmd_rollback
    fi
  done

  # 清理旧镜像
  docker image prune -f

  info "✅ 部署完成"
}

# ── SSL证书申请 ───────────────────────────────────────────────
cmd_ssl() {
  info "申请 Let's Encrypt SSL 证书..."
  cd $APP_DIR

  # 先用HTTP模式申请
  docker run --rm \
    -v "$APP_DIR/nginx/ssl:/etc/letsencrypt" \
    -v "$APP_DIR/certbot_www:/var/www/certbot" \
    -p 80:80 \
    certbot/certbot certonly \
    --standalone \
    --email $EMAIL \
    --agree-tos \
    --no-eff-email \
    -d $DOMAIN \
    -d www.$DOMAIN

  info "✅ SSL证书申请成功"

  # 设置自动续期（每天凌晨2点检查）
  (crontab -l 2>/dev/null; echo "0 2 * * * docker compose -f $APP_DIR/docker-compose.prod.yml restart certbot") | crontab -
}

# ── 数据库备份 ────────────────────────────────────────────────
cmd_backup() {
  info "开始数据库备份..."
  cd $APP_DIR
  source .env

  BACKUP_FILE="backups/db_$(date +%Y%m%d_%H%M%S).sql.gz"

  docker exec webtemplate_db_prod \
    mysqldump -u root -p"$MYSQL_ROOT_PASSWORD" "$MYSQL_DATABASE" \
    | gzip > $BACKUP_FILE

  info "✅ 备份完成: $BACKUP_FILE"

  # 只保留最近30天备份
  find backups/ -name "*.sql.gz" -mtime +30 -delete
  info "已清理30天前的旧备份"
}

# ── 版本回滚 ──────────────────────────────────────────────────
cmd_rollback() {
  warn "执行版本回滚..."
  cd $APP_DIR

  # 获取上一个镜像
  PREV_IMAGE=$(docker images $DOCKER_IMAGE --format "{{.Tag}}" | sed -n '2p')

  if [ -z "$PREV_IMAGE" ]; then
    error "没有可回滚的版本"
  fi

  warn "回滚到版本: $PREV_IMAGE"
  IMAGE_TAG=$PREV_IMAGE docker compose -f docker-compose.prod.yml up -d --no-deps app

  info "✅ 回滚完成"
}
