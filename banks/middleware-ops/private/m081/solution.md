```bash
grep -n 'deprecated_mw_val' /etc/cron.d/db-dump
sed -i 's|deprecated_mw_val|0 1 * * * root /usr/local/bin/db-dump.sh|g' /etc/cron.d/db-dump
cat /etc/cron.d/db-dump
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/db-dump` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
