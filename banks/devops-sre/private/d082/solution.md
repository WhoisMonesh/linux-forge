```bash
docker run -d --name api-mock -p 8191:80 nginx:1.27-alpine
```

**Root cause & fix:** The target runtime resource or symlink for `Launch Container api-mock` was missing or misconfigured. Applying the command restores the expected link/container state.
