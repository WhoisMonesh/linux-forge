```bash
mkdir -p /root/incidents
last > /root/incidents/inc-last.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Recent Login Audit`. Executing this command enforces the required configuration cleanly.
