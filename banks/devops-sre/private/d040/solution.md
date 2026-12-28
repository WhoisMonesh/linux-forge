```bash
mkdir -p /root/incidents
free -h > /root/incidents/inc-free.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Memory Usage Snapshot`. Executing this command enforces the required configuration cleanly.
