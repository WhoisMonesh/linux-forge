```bash
mkdir -p /var/www/docs-site
chown root:www-data /var/www/docs-site
chmod 0755 /var/www/docs-site
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Docs Static Site Root`. Executing this command enforces the required configuration cleanly.
