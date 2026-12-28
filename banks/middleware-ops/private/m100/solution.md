```bash
grep -n 'LEGACY_DRIFT_M100' /etc/cron.d/staging-start
sed -i 's|LEGACY_DRIFT_M100|0 7 * * 1-5 root /usr/local/bin/staging-start.sh|g' /etc/cron.d/staging-start
cat /etc/cron.d/staging-start
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/staging-start` contained a drifted/misconfigured value (`LEGACY_DRIFT_M100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
