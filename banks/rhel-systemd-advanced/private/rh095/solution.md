```bash
grep -n 'LEGACY_DRIFT_RH095' /etc/systemd/system/watch-evt.path
sed -i 's|LEGACY_DRIFT_RH095|PathChanged=/opt/watch/evt|g' /etc/systemd/system/watch-evt.path
cat /etc/systemd/system/watch-evt.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-evt.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
