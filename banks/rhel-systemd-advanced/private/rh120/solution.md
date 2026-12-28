```bash
grep -n 'LEGACY_DRIFT_RH120' /etc/systemd/system/watch-log.path
sed -i 's|LEGACY_DRIFT_RH120|PathChanged=/opt/watch/log|g' /etc/systemd/system/watch-log.path
cat /etc/systemd/system/watch-log.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-log.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH120`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
