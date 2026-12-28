```bash
grep -n 'BROKEN_DIRECTIVE foo;' /etc/nginx/conf.d/fixsyn-dashboard.conf
sed -i 's|BROKEN_DIRECTIVE foo;|server_tokens off;|g' /etc/nginx/conf.d/fixsyn-dashboard.conf
cat /etc/nginx/conf.d/fixsyn-dashboard.conf
```

**Root cause & fix:** Replacing `BROKEN_DIRECTIVE foo;` with `server_tokens off;` restores valid configuration (`server_tokens off;`) without duplicating keys or corrupting the file.
