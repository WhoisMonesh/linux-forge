```bash
grep -n 'LEGACY_DRIFT_RH148' /etc/systemd/system/app-core.slice
sed -i 's|LEGACY_DRIFT_RH148|Description=Slice core|g' /etc/systemd/system/app-core.slice
cat /etc/systemd/system/app-core.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-core.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH148`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
