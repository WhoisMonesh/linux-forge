```bash
tar -czf /var/backups/systemd-cfg.tar.gz /etc/systemd/system
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Backup Systemd Units Archive`. Executing this command enforces the required configuration cleanly.
