```bash
grep -n 'LEGACY_DRIFT_RH185' /etc/systemd/system/app-mesh.slice
sed -i 's|LEGACY_DRIFT_RH185|Description=Slice mesh|g' /etc/systemd/system/app-mesh.slice
cat /etc/systemd/system/app-mesh.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-mesh.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH185`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
