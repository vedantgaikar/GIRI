# AWS Automated Backup & Recovery System

## 📌 Project Overview
This project automates the process of backing up important files and databases from an EC2 instance to an S3 bucket and provides a recovery mechanism to restore them.

It includes:
- Backup Script (`backup.sh`)
- Restore Script (`restore.sh`)
- IAM Policy (`iam-policy.json`)

---

## ⚙️ Prerequisites
1. An **AWS account** with access to EC2 and S3.
2. An **EC2 instance** with:
   - AWS CLI installed (`sudo apt install awscli -y`)
   - MySQL client installed (`sudo apt install mysql-client -y`)
3. An **S3 bucket** created (e.g., `my-backup-bucket`).
4. Attach an **IAM role** to EC2 using the provided policy (`iam-policy.json`).

---

## 🚀 Setup Instructions

### 1. Clone or Upload Project
```bash
scp aws-backup-project.zip ubuntu@<EC2-IP>:/home/ubuntu/
unzip aws-backup-project.zip
cd aws-backup-project
```

### 2. Configure AWS CLI (if using access keys)
```bash
aws configure
```

### 3. Update Variables in Scripts
- Edit `backup.sh` and `restore.sh`:
  - `BUCKET_NAME`
  - `DB_NAME`, `DB_USER`, `DB_PASS`
  - `FILES_TO_BACKUP` (directories you want to backup)

### 4. Run Backup Script
```bash
./backup.sh
```

This will:
- Backup files & database
- Upload to S3
- Write logs to `/var/log/backup.log`

### 5. Run Restore Script
```bash
./restore.sh
```

This will:
- Download the latest backup from S3
- Restore database dump or extract files

### 6. Automate Backups with Cron
```bash
crontab -e
```
Add line to run daily at 2 AM:
```
0 2 * * * /bin/bash /home/ubuntu/backup.sh
```

---

## 🔒 Security Best Practices
- Use IAM Roles instead of hardcoding keys.
- Enable **S3 bucket versioning** and **encryption**.
- Restrict access to S3 bucket via IAM policy.

---

## ✅ Example IAM Policy
```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "s3:PutObject",
        "s3:GetObject",
        "s3:ListBucket"
      ],
      "Resource": [
        "arn:aws:s3:::my-backup-bucket",
        "arn:aws:s3:::my-backup-bucket/*"
      ]
    }
  ]
}
```

---

## 📄 Logs
- Backup logs are stored at `/var/log/backup.log`

---

## 🎯 Outcome
- Automated, scheduled, and secure backup system.
- Quick disaster recovery using restore script.
