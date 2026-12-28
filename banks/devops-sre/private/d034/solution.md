```bash
mkdir -p /root/incidents
grep '401' /var/log/nginx/access.log > /root/incidents/inc-401-hits.log
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Capture HTTP 401 Auth Failures`. Executing this command enforces the required configuration cleanly.
