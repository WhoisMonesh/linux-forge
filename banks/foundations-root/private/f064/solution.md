```bash
ln -sfn /srv/releases/cart-svc/v3.1.2 /srv/live/cart-svc
```

**Root cause & fix:** The target runtime resource or symlink for `Activate cart-svc Release v3.1.2 via Symlink` was missing or misconfigured. Applying the command restores the expected link/container state.
