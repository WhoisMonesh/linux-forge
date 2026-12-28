```bash
grep -n 'LEGACY_DRIFT_RH065' /etc/systemd/system/watch-alert.path
sed -i 's|LEGACY_DRIFT_RH065|PathChanged=/opt/watch/alert|g' /etc/systemd/system/watch-alert.path
cat /etc/systemd/system/watch-alert.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-alert.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
