```bash
grep -n 'LEGACY_DRIFT_RH067' /etc/systemd/system/watch-app.path
sed -i 's|LEGACY_DRIFT_RH067|PathChanged=/opt/watch/app|g' /etc/systemd/system/watch-app.path
cat /etc/systemd/system/watch-app.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-app.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
