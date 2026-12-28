```bash
grep -n 'LEGACY_DRIFT_RH110' /etc/systemd/system/watch-hook.path
sed -i 's|LEGACY_DRIFT_RH110|PathChanged=/opt/watch/hook|g' /etc/systemd/system/watch-hook.path
cat /etc/systemd/system/watch-hook.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-hook.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH110`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
