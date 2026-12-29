```bash
grep -n 'deprecated_mw_val' /etc/cron.d/staging-stop
sed -i 's|deprecated_mw_val|0 22 * * * root /usr/local/bin/staging-stop.sh|g' /etc/cron.d/staging-stop
cat /etc/cron.d/staging-stop
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/staging-stop` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
