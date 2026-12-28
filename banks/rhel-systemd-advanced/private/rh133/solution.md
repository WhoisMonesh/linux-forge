```bash
grep -n 'LEGACY_DRIFT_RH133' /etc/systemd/system/app-bak.slice
sed -i 's|LEGACY_DRIFT_RH133|Description=Slice bak|g' /etc/systemd/system/app-bak.slice
cat /etc/systemd/system/app-bak.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-bak.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH133`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
