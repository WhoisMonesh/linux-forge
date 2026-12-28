```bash
grep -n 'BROKEN_DIRECTIVE foo;' /etc/nginx/conf.d/fixsyn-fraud.conf
sed -i 's|BROKEN_DIRECTIVE foo;|server_tokens off;|g' /etc/nginx/conf.d/fixsyn-fraud.conf
cat /etc/nginx/conf.d/fixsyn-fraud.conf
```

**Root cause & fix:** Replacing `BROKEN_DIRECTIVE foo;` with `server_tokens off;` restores valid configuration (`server_tokens off;`) without duplicating keys or corrupting the file.
