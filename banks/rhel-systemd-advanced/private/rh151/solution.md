```bash
grep -n 'LEGACY_DRIFT_RH151' /etc/systemd/system/app-data.slice
sed -i 's|LEGACY_DRIFT_RH151|Description=Slice data|g' /etc/systemd/system/app-data.slice
cat /etc/systemd/system/app-data.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-data.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH151`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
