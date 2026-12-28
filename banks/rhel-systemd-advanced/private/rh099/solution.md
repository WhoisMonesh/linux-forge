```bash
grep -n 'LEGACY_DRIFT_RH099' /etc/systemd/system/watch-fin.path
sed -i 's|LEGACY_DRIFT_RH099|PathChanged=/opt/watch/fin|g' /etc/systemd/system/watch-fin.path
cat /etc/systemd/system/watch-fin.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-fin.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
