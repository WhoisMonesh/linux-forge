```bash
mkdir -p /root/incidents
lsblk > /root/incidents/inc-lsblk.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Block Device Layout`. Executing this command enforces the required configuration cleanly.
