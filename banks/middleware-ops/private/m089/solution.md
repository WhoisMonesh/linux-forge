```bash
grep -n 'deprecated_mw_val' /etc/cron.d/cache-warm
sed -i 's|deprecated_mw_val|*/30 * * * * root /usr/local/bin/cache-warm.sh|g' /etc/cron.d/cache-warm
cat /etc/cron.d/cache-warm
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/cache-warm` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
