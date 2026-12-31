#!/bin/bash
# 自动备份脚本 — 加入 crontab 实现定时备份
# crontab: 0 3 * * * /opt/webtemplate/scripts/backup.sh >> /var/log/webtemplate-backup.log 2>&1

APP_DIR="/opt/webtemplate"
cd $APP_DIR
source .env

BACKUP_DIR="$APP_DIR/backups"
DATE=$(date +%Y%m%d_%H%M%S)
DB_FILE="$BACKUP_DIR/db_$DATE.sql.gz"
UPLOADS_FILE="$BACKUP_DIR/uploads_$DATE.tar.gz"

mkdir -p $BACKUP_DIR

echo "[$(date)] 开始备份..."

# 备份数据库
docker exec webtemplate_db_prod \
  mysqldump -u root -p"$MYSQL_ROOT_PASSWORD" \
  --single-transaction --routines --triggers \
  "$MYSQL_DATABASE" | gzip > $DB_FILE

echo "[$(date)] 数据库备份完成: $DB_FILE"

# 备份上传文件
tar -czf $UPLOADS_FILE uploads/
echo "[$(date)] 文件备份完成: $UPLOADS_FILE"

# 清理7天前备份
find $BACKUP_DIR -name "*.gz" -mtime +7 -delete
echo "[$(date)] 备份清理完成"

# 可选: 上传到OSS/S3
# ossutil cp $DB_FILE oss://your-bucket/backups/
# aws s3 cp $DB_FILE s3://your-bucket/backups/

echo "[$(date)] ✅ 备份全部完成"
