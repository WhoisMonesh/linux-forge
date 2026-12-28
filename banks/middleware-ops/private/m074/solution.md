```bash
grep -n 'LEGACY_DRIFT_M074' /etc/nginx/conf.d/cache.conf
sed -i 's|LEGACY_DRIFT_M074|proxy_cache_path /var/cache/nginx|g' /etc/nginx/conf.d/cache.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/cache.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
