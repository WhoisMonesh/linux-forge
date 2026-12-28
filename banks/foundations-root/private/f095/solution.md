```bash
grep 'invalid user admin' /var/log/auth.log > /root/t_ssh_admin.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Extract Failed SSH Admin Attempts`. Executing this command enforces the required configuration cleanly.
