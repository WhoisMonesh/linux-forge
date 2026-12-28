```bash
sed -i 's|proxy_read_timeout 1s;|proxy_read_timeout 60s;|g' /etc/nginx/conf.d/fix504-downloads.conf
```
