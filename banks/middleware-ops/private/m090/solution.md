```bash
grep -n 'LEGACY_DRIFT_M090' /etc/cron.d/metrics-flush
sed -i 's|LEGACY_DRIFT_M090|0 * * * * root /usr/local/bin/metrics-flush.sh|g' /etc/cron.d/metrics-flush
cat /etc/cron.d/metrics-flush
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/metrics-flush` contained a drifted/misconfigured value (`LEGACY_DRIFT_M090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
