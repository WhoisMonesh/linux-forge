```bash
docker run -d --name runner-alpine-2 alpine:3.20
```

**Root cause & fix:** The target runtime resource or symlink for `Launch Container runner-alpine-2` was missing or misconfigured. Applying the command restores the expected link/container state.
