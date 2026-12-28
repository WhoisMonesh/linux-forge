```bash
mkdir -p /root/incidents
iostat > /root/incidents/inc-iostat.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save IOStat Device Snapshot`. Executing this command enforces the required configuration cleanly.
