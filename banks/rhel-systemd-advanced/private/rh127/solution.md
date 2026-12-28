```bash
grep -n 'LEGACY_DRIFT_RH127' /etc/systemd/system/app-alert.slice
sed -i 's|LEGACY_DRIFT_RH127|Description=Slice alert|g' /etc/systemd/system/app-alert.slice
cat /etc/systemd/system/app-alert.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-alert.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH127`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
