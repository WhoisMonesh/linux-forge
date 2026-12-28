```bash
docker run -d --name status-web -p 8184:80 nginx:1.27-alpine
```

**Root cause & fix:** The target runtime resource or symlink for `Launch Container status-web` was missing or misconfigured. Applying the command restores the expected link/container state.
