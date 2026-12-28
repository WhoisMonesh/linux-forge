```bash
ln -sfn /srv/releases/billing-svc/v1.9.0 /srv/live/billing-svc
```

**Root cause & fix:** The target runtime resource or symlink for `Activate billing-svc Release v1.9.0 via Symlink` was missing or misconfigured. Applying the command restores the expected link/container state.
