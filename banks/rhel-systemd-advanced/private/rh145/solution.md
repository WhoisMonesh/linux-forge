```bash
grep -n 'LEGACY_DRIFT_RH145' /etc/systemd/system/app-ci.slice
sed -i 's|LEGACY_DRIFT_RH145|Description=Slice ci|g' /etc/systemd/system/app-ci.slice
cat /etc/systemd/system/app-ci.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-ci.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH145`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
