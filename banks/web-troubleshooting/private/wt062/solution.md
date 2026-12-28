```bash
grep -n 'proxy_read_timeout 1s;' /etc/nginx/conf.d/fix504-downloads.conf
sed -i 's|proxy_read_timeout 1s;|proxy_read_timeout 60s;|g' /etc/nginx/conf.d/fix504-downloads.conf
cat /etc/nginx/conf.d/fix504-downloads.conf
```

**Root cause & fix:** Replacing `proxy_read_timeout 1s;` with `proxy_read_timeout 60s;` restores valid configuration (`proxy_read_timeout 60s;`) without duplicating keys or corrupting the file.
