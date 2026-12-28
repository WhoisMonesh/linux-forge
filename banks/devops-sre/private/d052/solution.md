```bash
mkdir -p /root/incidents
traceroute db.internal > /root/incidents/inc-traceroute.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Traceroute to Database`. Executing this command enforces the required configuration cleanly.
