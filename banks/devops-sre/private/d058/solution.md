```bash
mkdir -p /root/incidents
who > /root/incidents/inc-who.txt
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Save Active TTY Sessions`. Executing this command enforces the required configuration cleanly.
