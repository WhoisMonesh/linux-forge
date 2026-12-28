```bash
grep -n 'LEGACY_DRIFT_RH136' /etc/systemd/system/app-blob.slice
sed -i 's|LEGACY_DRIFT_RH136|Description=Slice blob|g' /etc/systemd/system/app-blob.slice
cat /etc/systemd/system/app-blob.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-blob.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH136`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
