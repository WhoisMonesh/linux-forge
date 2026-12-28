```bash
docker run -d --name green-web -p 8190:80 nginx:1.27-alpine
```

**Root cause & fix:** The target runtime resource or symlink for `Launch Container green-web` was missing or misconfigured. Applying the command restores the expected link/container state.
