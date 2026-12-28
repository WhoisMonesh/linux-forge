```bash
grep -n 'LEGACY_DRIFT_M071' /etc/nginx/conf.d/tls.conf
sed -i 's|LEGACY_DRIFT_M071|ssl_protocols TLSv1.2 TLSv1.3;|g' /etc/nginx/conf.d/tls.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/tls.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M071`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
