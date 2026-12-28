```bash
grep -n 'LEGACY_DRIFT_M070' /etc/nginx/conf.d/realip.conf
sed -i 's|LEGACY_DRIFT_M070|real_ip_header X-Forwarded-For;|g' /etc/nginx/conf.d/realip.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/realip.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
