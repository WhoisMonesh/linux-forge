```bash
grep '^sudo:' /etc/group > /root/t_sudo_grp.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Extract Sudo Group Line`. Executing this command enforces the required configuration cleanly.
