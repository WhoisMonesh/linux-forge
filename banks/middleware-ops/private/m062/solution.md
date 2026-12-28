```bash
grep -n 'LEGACY_DRIFT_M062' /etc/nginx/conf.d/gzip.conf
sed -i 's|LEGACY_DRIFT_M062|gzip on;|g' /etc/nginx/conf.d/gzip.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/gzip.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M062`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
