```bash
grep -n 'LEGACY_DRIFT_M088' /etc/cron.d/queue-depth
sed -i 's|LEGACY_DRIFT_M088|*/15 * * * * root /usr/local/bin/queue-depth.sh|g' /etc/cron.d/queue-depth
cat /etc/cron.d/queue-depth
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/queue-depth` contained a drifted/misconfigured value (`LEGACY_DRIFT_M088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
