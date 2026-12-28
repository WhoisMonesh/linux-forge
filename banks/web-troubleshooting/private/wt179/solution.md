```bash
sed -i 's|TLSv1 TLSv1.1;|ssl_protocols TLSv1.2 TLSv1.3;|g' /etc/nginx/conf.d/fixtls-dashboard.conf
```
