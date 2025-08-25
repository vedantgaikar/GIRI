#!/bin/bash
# demo-test.sh - Run a demo test for AWS Automated Backup & Recovery System

# Exit on error
set -e

echo "=== AWS Backup & Recovery Demo Test ==="

# Step 1: Create dummy directory
echo "[1/5] Creating dummy files..."
mkdir -p ~/test-data
echo "Hello AWS Backup System!" > ~/test-data/file1.txt
echo "This is a test file." > ~/test-data/file2.txt

# Step 2: Create dummy database
echo "[2/5] Creating dummy MySQL database..."
mysql -u root -p -e "CREATE DATABASE IF NOT EXISTS testdb;"
mysql -u root -p -e "USE testdb; CREATE TABLE IF NOT EXISTS users(id INT, name VARCHAR(50));"
mysql -u root -p -e "USE testdb; INSERT INTO users VALUES (1, 'Alice'), (2, 'Bob');"

# Step 3: Update backup.sh variables (user must set manually before running demo)
echo "[3/5] Make sure backup.sh has correct values:"
echo "FILES_TO_BACKUP=~/test-data"
echo "DB_NAME=testdb"
echo "DB_USER=root"
echo "DB_PASS=your_mysql_password"

# Step 4: Run backup
echo "[4/5] Running backup script..."
./backup.sh

# Step 5: Run restore
echo "[5/5] Running restore script..."
./restore.sh

echo "=== Demo Test Completed ==="
echo "Verify files in ~/test-data and MySQL database 'testdb'."
