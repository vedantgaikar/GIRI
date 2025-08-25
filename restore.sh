#!/bin/bash
BUCKET_NAME="my-backup-bucket"
RESTORE_DIR="/tmp/restore"
LATEST_FILE=$(aws s3 ls s3://$BUCKET_NAME/backups/ | sort | tail -n 1 | awk '{print $4}')
mkdir -p $RESTORE_DIR
aws s3 cp s3://$BUCKET_NAME/backups/$LATEST_FILE $RESTORE_DIR/
if [[ $LATEST_FILE == *.sql ]]; then
    mysql -u admin -p'password' mydb < $RESTORE_DIR/$LATEST_FILE
    echo "Database restored successfully!"
fi
if [[ $LATEST_FILE == *.tar.gz ]]; then
    tar -xzf $RESTORE_DIR/$LATEST_FILE -C /
    echo "Files restored successfully!"
fi
