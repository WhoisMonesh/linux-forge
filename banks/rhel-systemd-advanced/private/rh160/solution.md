```bash
grep -n 'LEGACY_DRIFT_RH160' /etc/systemd/system/app-file.slice
sed -i 's|LEGACY_DRIFT_RH160|Description=Slice file|g' /etc/systemd/system/app-file.slice
cat /etc/systemd/system/app-file.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-file.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH160`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
