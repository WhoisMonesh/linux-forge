```bash
docker run -d --name blue-web -p 8189:80 nginx:1.27-alpine
```

**Root cause & fix:** The target runtime resource or symlink for `Launch Container blue-web` was missing or misconfigured. Applying the command restores the expected link/container state.
