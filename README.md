# Server Automation Toolkit
Bash scripts that automate routine server maintenance on an AWS EC2 (Ubuntu) instance.

## What it does
- **check_system.sh**: logs disk and memory usage every 5 minutes, warns above 80%
- **backup_to_s3.sh**: tars data and uploads a timestamped backup to S3 daily at 2:00
- **cleanup_logs.sh**: deletes logs older than 7 days, daily at 2:30
- **crontab.example**: the cron schedule used

## Stack
Linux (Ubuntu), Bash, AWS EC2, S3, IAM role, cron

## Setup
1. Launch an EC2 instance and attach an IAM role with S3 access
2. Create an S3 bucket and set its name in backup_to_s3.sh
3. Copy the scripts, run `chmod +x *.sh`, then load the schedule with `crontab crontab.example`

## Screenshots
![S3 backups](screenshots/s3-backups.png)
![Cron jobs](screenshots/cron-jobs.png)
![Monitor log](screenshots/monitor-log.png)
![Cleanup test](screenshots/cleanup-test.png)
