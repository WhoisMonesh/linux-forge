```bash
docker run -d --name redis-session -p 6383:6379 redis:7-alpine
```

**Root cause & fix:** The target runtime resource or symlink for `Launch Container redis-session` was missing or misconfigured. Applying the command restores the expected link/container state.
