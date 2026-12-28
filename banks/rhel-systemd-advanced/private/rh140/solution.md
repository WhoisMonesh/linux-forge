```bash
grep -n 'LEGACY_DRIFT_RH140' /etc/systemd/system/app-calc.slice
sed -i 's|LEGACY_DRIFT_RH140|Description=Slice calc|g' /etc/systemd/system/app-calc.slice
cat /etc/systemd/system/app-calc.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-calc.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH140`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
