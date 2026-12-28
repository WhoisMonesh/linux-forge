```bash
grep -n 'LEGACY_DRIFT_RH138' /etc/systemd/system/app-bus.slice
sed -i 's|LEGACY_DRIFT_RH138|Description=Slice bus|g' /etc/systemd/system/app-bus.slice
cat /etc/systemd/system/app-bus.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-bus.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH138`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
