```bash
mkdir -p /root/incidents
uptime > /root/incidents/inc-uptime.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Incident Load Average`. Executing this command enforces the required configuration cleanly.
