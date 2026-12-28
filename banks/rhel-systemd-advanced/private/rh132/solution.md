```bash
grep -n 'LEGACY_DRIFT_RH132' /etc/systemd/system/app-auto.slice
sed -i 's|LEGACY_DRIFT_RH132|Description=Slice auto|g' /etc/systemd/system/app-auto.slice
cat /etc/systemd/system/app-auto.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-auto.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH132`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
