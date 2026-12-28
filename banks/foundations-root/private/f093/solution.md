```bash
cut -d: -f1 /etc/passwd | sort > /root/t_sorted_users.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Sorted Username List`. Executing this command enforces the required configuration cleanly.
