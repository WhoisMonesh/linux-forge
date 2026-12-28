```bash
mkdir -p /var/www/marketing
chown root:www-data /var/www/marketing
chmod 0755 /var/www/marketing
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Marketing Webroot Permissions`. Executing this command enforces the required configuration cleanly.
