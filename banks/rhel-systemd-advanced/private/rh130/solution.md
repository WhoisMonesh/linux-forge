```bash
grep -n 'LEGACY_DRIFT_RH130' /etc/systemd/system/app-arch.slice
sed -i 's|LEGACY_DRIFT_RH130|Description=Slice arch|g' /etc/systemd/system/app-arch.slice
cat /etc/systemd/system/app-arch.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-arch.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH130`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
