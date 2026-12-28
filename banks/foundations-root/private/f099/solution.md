```bash
wc -l /etc/passwd > /root/t_pw_wc.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Count Total Lines in /etc/passwd`. Executing this command enforces the required configuration cleanly.
