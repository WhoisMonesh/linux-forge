```bash
grep -n 'LEGACY_DRIFT_M066' /etc/nginx/conf.d/hsts.conf
sed -i 's|LEGACY_DRIFT_M066|Strict-Transport-Security|g' /etc/nginx/conf.d/hsts.conf
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/nginx/conf.d/hsts.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_M066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
