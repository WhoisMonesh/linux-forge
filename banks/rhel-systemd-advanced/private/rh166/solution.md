```bash
grep -n 'LEGACY_DRIFT_RH166' /etc/systemd/system/app-geo.slice
sed -i 's|LEGACY_DRIFT_RH166|Description=Slice geo|g' /etc/systemd/system/app-geo.slice
cat /etc/systemd/system/app-geo.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-geo.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH166`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
