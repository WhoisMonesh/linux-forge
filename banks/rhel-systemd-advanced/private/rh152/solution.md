```bash
grep -n 'LEGACY_DRIFT_RH152' /etc/systemd/system/app-db.slice
sed -i 's|LEGACY_DRIFT_RH152|Description=Slice db|g' /etc/systemd/system/app-db.slice
cat /etc/systemd/system/app-db.slice
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/app-db.slice` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH152`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
