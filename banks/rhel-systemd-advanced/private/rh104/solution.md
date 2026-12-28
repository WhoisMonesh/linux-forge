```bash
grep -n 'LEGACY_DRIFT_RH104' /etc/systemd/system/watch-geo.path
sed -i 's|LEGACY_DRIFT_RH104|PathChanged=/opt/watch/geo|g' /etc/systemd/system/watch-geo.path
cat /etc/systemd/system/watch-geo.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-geo.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
