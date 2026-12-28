```bash
mkdir -p /root/incidents
grep '502' /var/log/nginx/access.log > /root/incidents/inc-502-hits.log
```
