```bash
ln -sfn /srv/releases/shipping-svc/v2.0.4 /srv/live/shipping-svc
```

**Root cause & fix:** The target runtime resource or symlink for `Activate shipping-svc Release v2.0.4 via Symlink` was missing or misconfigured. Applying the command restores the expected link/container state.
