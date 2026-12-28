```bash
mkdir -p /root/incidents
ip route > /root/incidents/inc-routes.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Kernel Routing Table`. Executing this command enforces the required configuration cleanly.
