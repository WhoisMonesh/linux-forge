```bash
grep -n 'deprecated_mw_val' /etc/cron.d/nginx-rotate
sed -i 's|deprecated_mw_val|0 3 * * * root /usr/local/bin/nginx-rotate.sh|g' /etc/cron.d/nginx-rotate
nginx -t
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/nginx-rotate` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
