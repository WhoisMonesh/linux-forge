```bash
mkdir -p /srv/staging-drop
chown root:ops /srv/staging-drop
chmod 1777 /srv/staging-drop
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Sticky Staging Dropzone`. Executing this command enforces the required configuration cleanly.
