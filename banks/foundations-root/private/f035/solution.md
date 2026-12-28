```bash
mkdir -p /srv/finance
chown root:fin-team /srv/finance
chmod 2770 /srv/finance
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `SGID Finance Vault Directory`. Executing this command enforces the required configuration cleanly.
