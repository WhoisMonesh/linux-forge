```bash
docker run -d --name redis-queue -p 6385:6379 redis:7-alpine
```

**Root cause & fix:** The target runtime resource or symlink for `Launch Container redis-queue` was missing or misconfigured. Applying the command restores the expected link/container state.
