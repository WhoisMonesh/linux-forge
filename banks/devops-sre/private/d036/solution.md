```bash
mkdir -p /root/incidents
ps aux > /root/incidents/inc-ps.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Process Table During Incident`. Executing this command enforces the required configuration cleanly.
