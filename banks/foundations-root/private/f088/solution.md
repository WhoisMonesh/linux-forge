```bash
grep '^root:' /etc/passwd > /root/t_root_pw.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Filter Root Entries in /etc/passwd`. Executing this command enforces the required configuration cleanly.
