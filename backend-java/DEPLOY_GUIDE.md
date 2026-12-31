# 部署指南

## 第一次上线（10步完成）

### 1. 准备服务器
- 购买 VPS：阿里云 ECS / 腾讯云 CVM / DigitalOcean
- 推荐配置：2核4G，40G SSD，Ubuntu 22.04
- 开放端口：22(SSH)、80(HTTP)、443(HTTPS)

### 2. 配置 GitHub Secrets
在 GitHub → Settings → Secrets → Actions 添加：

| Secret名称            | 说明                        |
|----------------------|-----------------------------|
| DOCKERHUB_USERNAME   | Docker Hub 用户名           |
| DOCKERHUB_TOKEN      | Docker Hub Access Token     |
| PROD_SERVER_HOST     | 服务器公网IP                |
| PROD_SERVER_USER     | SSH用户名 (如 root/ubuntu)  |
| PROD_SSH_KEY         | SSH私钥内容                 |
| SLACK_WEBHOOK_URL    | Slack通知(可选)             |

### 3. 服务器一键初始化
```bash
# SSH登录服务器
ssh root@your-server-ip

# 下载并执行部署脚本
curl -fsSL https://raw.githubusercontent.com/your-org/website-backend/main/scripts/deploy.sh -o deploy.sh
bash deploy.sh setup
```

### 4. 配置 .env 文件
```bash
nano /opt/webtemplate/.env
# 填写数据库密码、JWT密钥、域名等
```

### 5. 推送代码自动触发部署
```bash
git push origin main
# GitHub Actions 自动：测试 → 构建镜像 → 推送 → 部署到服务器
```

---

## 日常运维命令

```bash
# 查看服务状态
docker compose -f docker-compose.prod.yml ps

# 查看应用日志
docker logs webtemplate_app_prod -f

# 手动备份
bash /opt/webtemplate/scripts/backup.sh

# 手动更新
bash /opt/webtemplate/scripts/deploy.sh update

# 版本回滚
bash /opt/webtemplate/scripts/deploy.sh rollback

# 重新申请SSL
bash /opt/webtemplate/scripts/deploy.sh ssl
```

---

## 推荐云服务商（国内）

| 用途     | 推荐服务         | 免费额度        |
|---------|-----------------|----------------|
| 服务器   | 阿里云ECS        | 无，约80元/月  |
| MySQL   | 阿里云RDS        | 无，可用Docker代替 |
| 对象存储 | 阿里云OSS        | 40GB免费        |
| CDN     | 阿里云CDN        | 有免费额度      |
| 域名    | 阿里云万网        | 约60元/年       |
| SSL     | Let's Encrypt   | 永久免费        |

## 推荐云服务商（海外）

| 用途     | 推荐服务         | 免费额度        |
|---------|-----------------|----------------|
| 服务器   | DigitalOcean    | $200新用户赠送  |
| 数据库   | PlanetScale     | 免费5GB MySQL   |
| 对象存储 | Cloudflare R2   | 10GB免费        |
| CDN     | Cloudflare      | 永久免费套餐    |
| 部署平台 | Railway         | $5/月免费额度   |
