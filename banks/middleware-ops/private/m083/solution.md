```bash
grep -n 'LEGACY_DRIFT_M083' /etc/cron.d/nginx-rotate
sed -i 's|LEGACY_DRIFT_M083|0 3 * * * root /usr/local/bin/nginx-rotate.sh|g' /etc/cron.d/nginx-rotate
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/nginx-rotate` contained a drifted/misconfigured value (`LEGACY_DRIFT_M083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
