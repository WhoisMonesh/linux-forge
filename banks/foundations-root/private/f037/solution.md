```bash
mkdir -p /srv/design
chown root:ux-team /srv/design
chmod 2775 /srv/design
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `SGID Design Assets Folder`. Executing this command enforces the required configuration cleanly.
