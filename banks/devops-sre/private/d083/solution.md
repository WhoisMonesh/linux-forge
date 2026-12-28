```bash
docker run -d --name auth-mock -p 8192:80 nginx:1.27-alpine
```

**Root cause & fix:** The target runtime resource or symlink for `Launch Container auth-mock` was missing or misconfigured. Applying the command restores the expected link/container state.
