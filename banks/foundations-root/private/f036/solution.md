```bash
mkdir -p /srv/research
chown root:res-team /srv/research
chmod 2770 /srv/research
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `SGID Research Share`. Executing this command enforces the required configuration cleanly.
