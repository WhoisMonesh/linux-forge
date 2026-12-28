```bash
ln -sfn /srv/releases/gateway-svc/v7.3.1 /srv/live/gateway-svc
```

**Root cause & fix:** The target runtime resource or symlink for `Activate gateway-svc Release v7.3.1 via Symlink` was missing or misconfigured. Applying the command restores the expected link/container state.
