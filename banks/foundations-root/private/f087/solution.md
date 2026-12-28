```bash
sha256sum /etc/crontab > /root/cron.sha256
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `SHA-256 Digest of /etc/crontab`. Executing this command enforces the required configuration cleanly.
