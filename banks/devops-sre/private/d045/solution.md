```bash
mkdir -p /root/incidents
journalctl -n 20 > /root/incidents/inc-journal.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Recent Systemd Journal`. Executing this command enforces the required configuration cleanly.
