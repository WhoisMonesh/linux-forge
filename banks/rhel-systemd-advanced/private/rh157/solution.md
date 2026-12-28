```bash
grep -n 'LEGACY_DRIFT_RH157' /etc/systemd/system/app-evt.slice
sed -i 's|LEGACY_DRIFT_RH157|Description=Slice evt|g' /etc/systemd/system/app-evt.slice
cat /etc/systemd/system/app-evt.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-evt.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH157`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
