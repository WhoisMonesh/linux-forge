```bash
mkdir -p /srv/analytics
chown root:bi-team /srv/analytics
chmod 2770 /srv/analytics
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `SGID BI Analytics Share`. Executing this command enforces the required configuration cleanly.
