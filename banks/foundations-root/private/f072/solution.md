```bash
tar -czf /var/backups/ssh-cfg.tar.gz /etc/ssh
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Backup SSH Config Archive`. Executing this command enforces the required configuration cleanly.
