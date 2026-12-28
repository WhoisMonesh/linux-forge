```bash
grep -n 'LEGACY_DRIFT_M063' /etc/nginx/conf.d/keepalive.conf
sed -i 's|LEGACY_DRIFT_M063|keepalive_timeout 65;|g' /etc/nginx/conf.d/keepalive.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/keepalive.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M063`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
