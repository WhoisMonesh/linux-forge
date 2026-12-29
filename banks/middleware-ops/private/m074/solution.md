```bash
grep -n 'deprecated_mw_val' /etc/nginx/conf.d/cache.conf
sed -i 's|deprecated_mw_val|proxy_cache_path /var/cache/nginx|g' /etc/nginx/conf.d/cache.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/cache.conf` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
