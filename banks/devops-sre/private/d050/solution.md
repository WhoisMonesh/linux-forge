```bash
mkdir -p /root/incidents
ip addr > /root/incidents/inc-addrs.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Network Interface Dump`. Executing this command enforces the required configuration cleanly.
