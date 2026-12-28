```bash
mkdir -p /root/incidents
dmesg > /root/incidents/inc-dmesg.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Kernel Ring Buffer`. Executing this command enforces the required configuration cleanly.
