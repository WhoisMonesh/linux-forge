```bash
mkdir -p /root/incidents
vmstat > /root/incidents/inc-vmstat.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save VMStat CPU/IO Snapshot`. Executing this command enforces the required configuration cleanly.
