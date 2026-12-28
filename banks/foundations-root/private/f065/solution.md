```bash
ln -sfn /srv/releases/catalog-svc/v5.0.0 /srv/live/catalog-svc
```

**Root cause & fix:** The target runtime resource or symlink for `Activate catalog-svc Release v5.0.0 via Symlink` was missing or misconfigured. Applying the command restores the expected link/container state.
