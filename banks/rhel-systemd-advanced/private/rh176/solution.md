```bash
grep -n 'LEGACY_DRIFT_RH176' /etc/systemd/system/app-img.slice
sed -i 's|LEGACY_DRIFT_RH176|Description=Slice img|g' /etc/systemd/system/app-img.slice
cat /etc/systemd/system/app-img.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-img.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH176`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
