```bash
mkdir -p /var/tmp/uploads
chown root:www-data /var/tmp/uploads
chmod 1777 /var/tmp/uploads
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Sticky Upload Quarantine`. Executing this command enforces the required configuration cleanly.
