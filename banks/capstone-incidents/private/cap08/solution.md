```bash
chmod +x /usr/local/bin/nightly-backup.sh
sed -i 's|OnCalendar=yearly|OnCalendar=daily|g' /etc/systemd/system/nightly-backup.timer
sed -i 's|"enabled": false|"enabled": true|g' /opt/backup/config.json
sed -i 's|"retentionDays": 3|"retentionDays": 30|g' /opt/backup/config.json
```

**Root cause & fix:** Backups were blocked by a non-executable script, a mis-scheduled `yearly` timer, and disabled JSON backup configuration.
