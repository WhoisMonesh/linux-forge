```bash
grep -n 'LEGACY_DRIFT_RH088' /etc/systemd/system/watch-cron.path
sed -i 's|LEGACY_DRIFT_RH088|PathChanged=/opt/watch/cron|g' /etc/systemd/system/watch-cron.path
cat /etc/systemd/system/watch-cron.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-cron.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
