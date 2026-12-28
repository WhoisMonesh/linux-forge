```bash
grep '^docker:' /etc/group > /root/t_docker_grp.txt
```

**Root cause & fix:** The target runtime resource or symlink for `Extract Docker Group Line` was missing or misconfigured. Applying the command restores the expected link/container state.
