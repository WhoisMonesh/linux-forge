```bash
grep -n 'deprecated_mw_val' /etc/cron.d/sec-scan
sed -i 's|deprecated_mw_val|0 2 * * 0 root /usr/local/bin/sec-scan.sh|g' /etc/cron.d/sec-scan
cat /etc/cron.d/sec-scan
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/sec-scan` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
