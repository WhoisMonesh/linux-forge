```bash
grep -n 'deprecated_mw_val' /etc/cron.d/s3-sync
sed -i 's|deprecated_mw_val|0 5 * * * root /usr/local/bin/s3-sync.sh|g' /etc/cron.d/s3-sync
cat /etc/cron.d/s3-sync
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/s3-sync` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
