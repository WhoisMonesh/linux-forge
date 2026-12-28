```bash
mkdir -p /srv/engineering
chown root:eng-team /srv/engineering
chmod 2770 /srv/engineering
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `SGID Engineering Workspace`. Executing this command enforces the required configuration cleanly.
