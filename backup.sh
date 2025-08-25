#!/bin/bash
BUCKET_NAME="my-backup-bucket"
TIMESTAMP=$(date +"%F-%H-%M-%S")
BACKUP_DIR="/tmp/backup-$TIMESTAMP"
LOG_FILE="/var/log/backup.log"
FILES_TO_BACKUP="/etc /home/ubuntu"
DB_NAME="mydb"
DB_USER="admin"
DB_PASS="password"
mkdir -p $BACKUP_DIR
tar -czf $BACKUP_DIR/files-$TIMESTAMP.tar.gz $FILES_TO_BACKUP
mysqldump -u $DB_USER -p$DB_PASS $DB_NAME > $BACKUP_DIR/db-$TIMESTAMP.sql
aws s3 cp $BACKUP_DIR/files-$TIMESTAMP.tar.gz s3://$BUCKET_NAME/backups/
aws s3 cp $BACKUP_DIR/db-$TIMESTAMP.sql s3://$BUCKET_NAME/backups/
rm -rf $BACKUP_DIR
echo "[$(date)] Backup completed and uploaded to S3 bucket: $BUCKET_NAME" >> $LOG_FILE
