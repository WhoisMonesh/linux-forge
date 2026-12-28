```bash
mkdir -p /root/incidents
resolvectl > /root/incidents/inc-resolv.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Resolver Diagnostics`. Executing this command enforces the required configuration cleanly.
