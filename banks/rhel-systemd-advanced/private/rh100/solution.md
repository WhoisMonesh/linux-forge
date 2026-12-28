```bash
grep -n 'LEGACY_DRIFT_RH100' /etc/systemd/system/watch-flag.path
sed -i 's|LEGACY_DRIFT_RH100|PathChanged=/opt/watch/flag|g' /etc/systemd/system/watch-flag.path
cat /etc/systemd/system/watch-flag.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-flag.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
