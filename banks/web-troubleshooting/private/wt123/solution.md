```bash
sed -i 's|BROKEN_DIRECTIVE foo;|server_tokens off;|g' /etc/nginx/conf.d/fixsyn-analytics.conf
```
