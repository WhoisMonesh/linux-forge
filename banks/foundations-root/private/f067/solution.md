```bash
ln -sfn /srv/releases/notify-svc/v1.5.8 /srv/live/notify-svc
```

**Root cause & fix:** The target runtime resource or symlink for `Activate notify-svc Release v1.5.8 via Symlink` was missing or misconfigured. Applying the command restores the expected link/container state.
