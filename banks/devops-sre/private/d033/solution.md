```bash
mkdir -p /root/incidents
grep '502' /var/log/nginx/access.log > /root/incidents/inc-502-hits.log
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Capture All HTTP 502 Outage Lines`. Executing this command enforces the required configuration cleanly.
