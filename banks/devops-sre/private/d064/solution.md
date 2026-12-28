```bash
docker run -d --name cache-redis-2 -p 6382:6379 redis:7-alpine
```

**Root cause & fix:** The target runtime resource or symlink for `Launch Container cache-redis-2` was missing or misconfigured. Applying the command restores the expected link/container state.
