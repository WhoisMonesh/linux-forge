```bash
grep -n 'LEGACY_DRIFT_RH184' /etc/systemd/system/app-map.slice
sed -i 's|LEGACY_DRIFT_RH184|Description=Slice map|g' /etc/systemd/system/app-map.slice
cat /etc/systemd/system/app-map.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-map.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH184`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
