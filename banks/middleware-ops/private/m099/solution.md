```bash
grep -n 'LEGACY_DRIFT_M099' /etc/cron.d/staging-stop
sed -i 's|LEGACY_DRIFT_M099|0 22 * * * root /usr/local/bin/staging-stop.sh|g' /etc/cron.d/staging-stop
cat /etc/cron.d/staging-stop
```

**Root cause & fix:** The pre-staged file `/etc/cron.d/staging-stop` contained a drifted/misconfigured value (`LEGACY_DRIFT_M099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
