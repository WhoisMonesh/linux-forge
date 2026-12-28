```bash
grep -n 'LEGACY_DRIFT_RH155' /etc/systemd/system/app-edge.slice
sed -i 's|LEGACY_DRIFT_RH155|Description=Slice edge|g' /etc/systemd/system/app-edge.slice
cat /etc/systemd/system/app-edge.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-edge.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH155`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
