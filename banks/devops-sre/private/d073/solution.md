```bash
docker run -d --name portal-web -p 8185:80 nginx:1.27-alpine
```

**Root cause & fix:** The target runtime resource or symlink for `Launch Container portal-web` was missing or misconfigured. Applying the command restores the expected link/container state.
