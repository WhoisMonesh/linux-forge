```bash
grep -n 'LEGACY_DRIFT_RH180' /etc/systemd/system/app-key.slice
sed -i 's|LEGACY_DRIFT_RH180|Description=Slice key|g' /etc/systemd/system/app-key.slice
cat /etc/systemd/system/app-key.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-key.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH180`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
