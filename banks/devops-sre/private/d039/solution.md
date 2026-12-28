```bash
mkdir -p /root/incidents
df -h > /root/incidents/inc-df.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Disk Usage Snapshot`. Executing this command enforces the required configuration cleanly.
