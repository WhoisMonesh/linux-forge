```bash
grep -n 'LEGACY_DRIFT_RH182' /etc/systemd/system/app-log.slice
sed -i 's|LEGACY_DRIFT_RH182|Description=Slice log|g' /etc/systemd/system/app-log.slice
cat /etc/systemd/system/app-log.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-log.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH182`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
