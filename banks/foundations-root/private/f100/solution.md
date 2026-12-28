```bash
grep 'internal' /etc/hosts > /root/t_internal_hosts.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Extract Internal Hosts Entries`. Executing this command enforces the required configuration cleanly.
