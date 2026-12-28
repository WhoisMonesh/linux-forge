```bash
grep '/bin/bash' /etc/passwd > /root/t_bash_accts.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `List Interactive Bash Accounts`. Executing this command enforces the required configuration cleanly.
