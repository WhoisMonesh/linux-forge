Inspect `/etc/audit/rules.d/cron.rules` first to locate the drifted setting. Update the line so it enforces `-w /etc/crontab -p wa -k cron` without deleting the rest of the file.
