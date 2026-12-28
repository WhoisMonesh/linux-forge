```bash
grep -n 'LEGACY_DRIFT_RH163' /etc/systemd/system/app-flow.slice
sed -i 's|LEGACY_DRIFT_RH163|Description=Slice flow|g' /etc/systemd/system/app-flow.slice
cat /etc/systemd/system/app-flow.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-flow.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH163`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
