#!/bin/bash




REPO_DIR="/home/ubuntu/backup-folder/"
LOGFILE="/home/ubuntu/backup-folder/system-info.log"



THRESHOLD=80

USAGE=$(df -h)


CPU=$(top -bn1 | grep "Cpu(s)")

NOW=$(date)

if [ -n "$USAGE" ] && [ -n "$CPU" ];then
	echo "$NOW" >> "$LOGFILE"
	echo "======= Disk Usage ==========="
	echo "$USAGE" >> "$LOGFILE"
	echo "====== CPU =========== "
	echo "$CPU" >> "$LOGFILE"
	echo "-------------------------------------------------------" >> "$LOGFILE"
fi

cd "$REPO_DIR" || exit 

git add .
git commit -m "Automated backup on $NOW"
git push origin master

echo "[$NOW] Backup pushed to GitHub successfully."

exit 0
