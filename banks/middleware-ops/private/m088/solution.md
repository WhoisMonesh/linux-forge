```bash
grep -n 'deprecated_mw_val' /etc/cron.d/queue-depth
sed -i 's|deprecated_mw_val|*/15 * * * * root /usr/local/bin/queue-depth.sh|g' /etc/cron.d/queue-depth
cat /etc/cron.d/queue-depth
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/queue-depth` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
