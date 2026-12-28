```bash
tar -czf /var/backups/webroot.tar.gz /var/www/html
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Archive Default Webroot`. Executing this command enforces the required configuration cleanly.
