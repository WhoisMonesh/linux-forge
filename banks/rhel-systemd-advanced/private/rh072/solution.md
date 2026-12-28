```bash
grep -n 'LEGACY_DRIFT_RH072' /etc/systemd/system/watch-batch.path
sed -i 's|LEGACY_DRIFT_RH072|PathChanged=/opt/watch/batch|g' /etc/systemd/system/watch-batch.path
cat /etc/systemd/system/watch-batch.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-batch.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
