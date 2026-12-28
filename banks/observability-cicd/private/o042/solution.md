```bash
grep -n 'LEGACY_DRIFT_O042' /opt/logging/cron-runs.yml
sed -i 's|LEGACY_DRIFT_O042|name: cron-runs|g' /opt/logging/cron-runs.yml
cat /opt/logging/cron-runs.yml
```

**Root cause & fix:** The pre-staged file `/opt/logging/cron-runs.yml` contained a drifted/misconfigured value (`LEGACY_DRIFT_O042`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
