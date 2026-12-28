```bash
grep '^nameserver' /etc/resolv.conf > /root/t_ns.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Extract Nameservers from resolv.conf`. Executing this command enforces the required configuration cleanly.
