```bash
grep -n 'LEGACY_DRIFT_RH098' /etc/systemd/system/watch-file.path
sed -i 's|LEGACY_DRIFT_RH098|PathChanged=/opt/watch/file|g' /etc/systemd/system/watch-file.path
cat /etc/systemd/system/watch-file.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-file.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH098`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
