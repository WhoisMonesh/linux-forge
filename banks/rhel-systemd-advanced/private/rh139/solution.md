```bash
grep -n 'LEGACY_DRIFT_RH139' /etc/systemd/system/app-cache.slice
sed -i 's|LEGACY_DRIFT_RH139|Description=Slice cache|g' /etc/systemd/system/app-cache.slice
cat /etc/systemd/system/app-cache.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-cache.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH139`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
