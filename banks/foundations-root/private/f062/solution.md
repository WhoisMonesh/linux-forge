```bash
ln -sfn /srv/releases/auth-svc/v2.4.1 /srv/live/auth-svc
```

**Root cause & fix:** The target runtime resource or symlink for `Activate auth-svc Release v2.4.1 via Symlink` was missing or misconfigured. Applying the command restores the expected link/container state.
