```bash
mkdir -p /root/incidents
tcpdump > /root/incidents/inc-tcpdump.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Packet Capture Summary`. Executing this command enforces the required configuration cleanly.
