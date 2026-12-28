```bash
tar -czf /var/backups/sudoers-cfg.tar.gz /etc/sudoers.d
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Backup Sudoers Drop-Ins Archive`. Executing this command enforces the required configuration cleanly.
