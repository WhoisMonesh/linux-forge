```bash
mkdir -p /root/incidents
sar > /root/incidents/inc-sar.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save SAR CPU Baseline`. Executing this command enforces the required configuration cleanly.
