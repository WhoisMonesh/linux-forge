```bash
grep -n 'LEGACY_DRIFT_RH173' /etc/systemd/system/app-hr.slice
sed -i 's|LEGACY_DRIFT_RH173|Description=Slice hr|g' /etc/systemd/system/app-hr.slice
cat /etc/systemd/system/app-hr.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-hr.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH173`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
