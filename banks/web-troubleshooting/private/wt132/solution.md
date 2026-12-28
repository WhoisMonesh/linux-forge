```bash
sed -i 's|BROKEN_DIRECTIVE foo;|server_tokens off;|g' /etc/nginx/conf.d/fixsyn-catalog.conf
cat /etc/nginx/conf.d/fixsyn-catalog.conf
```

**Why:** Replacing `BROKEN_DIRECTIVE foo;` with `server_tokens off;` restores valid configuration (`server_tokens off;`) without duplicating keys or corrupting the file.
