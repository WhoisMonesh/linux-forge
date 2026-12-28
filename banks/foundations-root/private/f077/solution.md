```bash
tar -czf /var/backups/localbin.tar.gz /usr/local/bin
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Archive Local Admin Scripts`. Executing this command enforces the required configuration cleanly.
