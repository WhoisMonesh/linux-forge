```bash
mkdir -p /root/incidents
ss -tulpn > /root/incidents/inc-ss.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Listening Sockets Snapshot`. Executing this command enforces the required configuration cleanly.
