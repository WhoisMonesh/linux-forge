```bash
docker run -d --name edge-nginx-1 -p 8181:80 nginx:1.27-alpine
```

**Root cause & fix:** The target runtime resource or symlink for `Launch Container edge-nginx-1` was missing or misconfigured. Applying the command restores the expected link/container state.
