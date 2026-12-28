```bash
cut -d: -f1 /etc/group | sort > /root/t_sorted_groups.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Sorted Group Names`. Executing this command enforces the required configuration cleanly.
