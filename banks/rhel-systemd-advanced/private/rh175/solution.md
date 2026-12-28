```bash
grep -n 'LEGACY_DRIFT_RH175' /etc/systemd/system/app-idx.slice
sed -i 's|LEGACY_DRIFT_RH175|Description=Slice idx|g' /etc/systemd/system/app-idx.slice
cat /etc/systemd/system/app-idx.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-idx.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH175`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
