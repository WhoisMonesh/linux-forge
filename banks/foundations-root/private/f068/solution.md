```bash
ln -sfn /srv/releases/search-svc/v6.1.0 /srv/live/search-svc
```

**Root cause & fix:** The target runtime resource or symlink for `Activate search-svc Release v6.1.0 via Symlink` was missing or misconfigured. Applying the command restores the expected link/container state.
