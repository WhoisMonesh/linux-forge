```bash
mkdir -p /root/incidents
dig +short db.internal > /root/incidents/inc-dns.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Verify Internal DB DNS Record`. Executing this command enforces the required configuration cleanly.
