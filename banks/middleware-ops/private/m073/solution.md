```bash
grep -n 'LEGACY_DRIFT_M073' /etc/nginx/conf.d/limitconn.conf
sed -i 's|LEGACY_DRIFT_M073|limit_conn_zone|g' /etc/nginx/conf.d/limitconn.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/limitconn.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
