```bash
grep -n 'LEGACY_DRIFT_RH142' /etc/systemd/system/app-cdn.slice
sed -i 's|LEGACY_DRIFT_RH142|Description=Slice cdn|g' /etc/systemd/system/app-cdn.slice
cat /etc/systemd/system/app-cdn.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-cdn.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH142`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
