```bash
mkdir -p /var/www/portal
chown root:www-data /var/www/portal
chmod 0755 /var/www/portal
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Customer Portal Webroot`. Executing this command enforces the required configuration cleanly.
