```bash
ln -sfn /srv/releases/checkout-svc/v4.2.3 /srv/live/checkout-svc
```

**Root cause & fix:** The target runtime resource or symlink for `Activate checkout-svc Release v4.2.3 via Symlink` was missing or misconfigured. Applying the command restores the expected link/container state.
