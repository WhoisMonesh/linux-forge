```bash
grep -n 'LEGACY_DRIFT_RH108' /etc/systemd/system/watch-gw.path
sed -i 's|LEGACY_DRIFT_RH108|PathChanged=/opt/watch/gw|g' /etc/systemd/system/watch-gw.path
cat /etc/systemd/system/watch-gw.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-gw.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH108`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
