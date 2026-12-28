```bash
grep -n 'LEGACY_DRIFT_RH122' /etc/systemd/system/watch-map.path
sed -i 's|LEGACY_DRIFT_RH122|PathChanged=/opt/watch/map|g' /etc/systemd/system/watch-map.path
cat /etc/systemd/system/watch-map.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-map.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH122`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
