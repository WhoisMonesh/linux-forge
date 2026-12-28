```bash
grep -n 'LEGACY_DRIFT_RH094' /etc/systemd/system/watch-etl.path
sed -i 's|LEGACY_DRIFT_RH094|PathChanged=/opt/watch/etl|g' /etc/systemd/system/watch-etl.path
cat /etc/systemd/system/watch-etl.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-etl.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH094`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
