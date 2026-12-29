```bash
grep -n 'deprecated_mw_val' /etc/cron.d/geoip-update
sed -i 's|deprecated_mw_val|45 3 * * * root /usr/local/bin/geoip-update.sh|g' /etc/cron.d/geoip-update
cat /etc/cron.d/geoip-update
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/geoip-update` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
