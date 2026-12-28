```bash
grep -n 'LEGACY_DRIFT_RH128' /etc/systemd/system/app-api.slice
sed -i 's|LEGACY_DRIFT_RH128|Description=Slice api|g' /etc/systemd/system/app-api.slice
cat /etc/systemd/system/app-api.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-api.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH128`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
