```bash
grep -n 'LEGACY_DRIFT_RH109' /etc/systemd/system/watch-ha.path
sed -i 's|LEGACY_DRIFT_RH109|PathChanged=/opt/watch/ha|g' /etc/systemd/system/watch-ha.path
cat /etc/systemd/system/watch-ha.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-ha.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH109`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
