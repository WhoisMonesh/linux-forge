```bash
mkdir -p /root/incidents
lsof -i > /root/incidents/inc-lsof.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Open Network File Descriptors`. Executing this command enforces the required configuration cleanly.
