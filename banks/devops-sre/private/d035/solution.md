```bash
mkdir -p /root/incidents
grep '9000' /var/log/nginx/error.log > /root/incidents/inc-upstream.log
```

**Root cause & fix:** System state did not satisfy acceptance criteria for `Capture Broken Upstream Port 9000`. Executing this command enforces the required configuration cleanly.
