```bash
grep -n 'LEGACY_DRIFT_M094' /etc/cron.d/archive-logs
sed -i 's|LEGACY_DRIFT_M094|0 4 1 * * root /usr/local/bin/archive-logs.sh|g' /etc/cron.d/archive-logs
cat /etc/cron.d/archive-logs
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/archive-logs` contained a drifted/misconfigured value (`LEGACY_DRIFT_M094`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
