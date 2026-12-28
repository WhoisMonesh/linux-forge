```bash
mkdir -p /var/www/status
chown root:www-data /var/www/status
chmod 0755 /var/www/status
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Status Page Webroot`. Executing this command enforces the required configuration cleanly.
