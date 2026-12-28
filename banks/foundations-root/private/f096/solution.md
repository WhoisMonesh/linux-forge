```bash
grep 'Accepted publickey' /var/log/auth.log > /root/t_ssh_ok.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Extract Accepted SSH Key Logins`. Executing this command enforces the required configuration cleanly.
