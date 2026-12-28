```bash
grep -n 'LEGACY_DRIFT_RH090' /etc/systemd/system/watch-db.path
sed -i 's|LEGACY_DRIFT_RH090|PathChanged=/opt/watch/db|g' /etc/systemd/system/watch-db.path
cat /etc/systemd/system/watch-db.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-db.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
