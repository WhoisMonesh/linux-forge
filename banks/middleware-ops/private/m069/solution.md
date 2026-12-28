```bash
grep -n 'LEGACY_DRIFT_M069' /etc/nginx/conf.d/proxybuf.conf
sed -i 's|LEGACY_DRIFT_M069|proxy_buffer_size 128k;|g' /etc/nginx/conf.d/proxybuf.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/proxybuf.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
