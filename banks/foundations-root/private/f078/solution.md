```bash
tar -czf /var/backups/security-cfg.tar.gz /etc/security
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Backup PAM Limits Archive`. Executing this command enforces the required configuration cleanly.
