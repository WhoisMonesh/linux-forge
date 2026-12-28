```bash
sed -i 's|TLSv1 TLSv1.1|TLSv1.2 TLSv1.3|g' /etc/nginx/conf.d/fixtls-analytics.conf
cat /etc/nginx/conf.d/fixtls-analytics.conf
```

**Why:** Replacing `TLSv1 TLSv1.1` with `TLSv1.2 TLSv1.3` restores valid configuration (`ssl_protocols TLSv1.2 TLSv1.3;`) without duplicating keys or corrupting the file.
