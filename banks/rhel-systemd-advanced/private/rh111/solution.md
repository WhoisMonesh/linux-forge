```bash
grep -n 'LEGACY_DRIFT_RH111' /etc/systemd/system/watch-hr.path
sed -i 's|LEGACY_DRIFT_RH111|PathChanged=/opt/watch/hr|g' /etc/systemd/system/watch-hr.path
cat /etc/systemd/system/watch-hr.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-hr.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH111`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
