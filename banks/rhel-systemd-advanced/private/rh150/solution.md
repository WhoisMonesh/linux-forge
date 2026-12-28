```bash
grep -n 'LEGACY_DRIFT_RH150' /etc/systemd/system/app-cron.slice
sed -i 's|LEGACY_DRIFT_RH150|Description=Slice cron|g' /etc/systemd/system/app-cron.slice
cat /etc/systemd/system/app-cron.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-cron.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH150`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
