```bash
tar -czf /var/backups/nginx-cfg.tar.gz /etc/nginx
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Backup Nginx Config Archive`. Executing this command enforces the required configuration cleanly.
