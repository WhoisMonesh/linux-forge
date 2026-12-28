```bash
grep nologin /etc/passwd > /root/t_nologin.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Extract All Nologin Accounts`. Executing this command enforces the required configuration cleanly.
