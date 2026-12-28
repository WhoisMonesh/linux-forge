```bash
mkdir -p /root/incidents
grep '9000' /var/log/nginx/error.log > /root/incidents/inc-upstream.log
```
