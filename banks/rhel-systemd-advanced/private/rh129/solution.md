```bash
grep -n 'LEGACY_DRIFT_RH129' /etc/systemd/system/app-app.slice
sed -i 's|LEGACY_DRIFT_RH129|Description=Slice app|g' /etc/systemd/system/app-app.slice
cat /etc/systemd/system/app-app.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-app.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH129`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
