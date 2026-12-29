```bash
grep -n 'deprecated_mw_val' /etc/cron.d/staging-start
sed -i 's|deprecated_mw_val|0 7 * * 1-5 root /usr/local/bin/staging-start.sh|g' /etc/cron.d/staging-start
cat /etc/cron.d/staging-start
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/staging-start` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
