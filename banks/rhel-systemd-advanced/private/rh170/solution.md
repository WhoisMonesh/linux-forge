```bash
grep -n 'LEGACY_DRIFT_RH170' /etc/systemd/system/app-gw.slice
sed -i 's|LEGACY_DRIFT_RH170|Description=Slice gw|g' /etc/systemd/system/app-gw.slice
cat /etc/systemd/system/app-gw.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-gw.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH170`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
