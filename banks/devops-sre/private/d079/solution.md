```bash
docker run -d --name canary-web -p 8188:80 nginx:1.27-alpine
```

**Root cause & fix:** The target runtime resource or symlink for `Launch Container canary-web` was missing or misconfigured. Applying the command restores the expected link/container state.
