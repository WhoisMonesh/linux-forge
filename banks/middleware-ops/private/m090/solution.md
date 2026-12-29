```bash
grep -n 'deprecated_mw_val' /etc/cron.d/metrics-flush
sed -i 's|deprecated_mw_val|0 * * * * root /usr/local/bin/metrics-flush.sh|g' /etc/cron.d/metrics-flush
cat /etc/cron.d/metrics-flush
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/metrics-flush` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
