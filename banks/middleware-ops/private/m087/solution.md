```bash
grep -n 'deprecated_mw_val' /etc/cron.d/disk-watch
sed -i 's|deprecated_mw_val|*/10 * * * * root /usr/local/bin/disk-watch.sh|g' /etc/cron.d/disk-watch
cat /etc/cron.d/disk-watch
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/disk-watch` contained a drifted/misconfigured value (`deprecated_mw_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
