```bash
docker run -d --name ubuntu-diag-1 ubuntu:24.04
```

**Root cause & fix:** The target runtime resource or symlink for `Launch Container ubuntu-diag-1` was missing or misconfigured. Applying the command restores the expected link/container state.
