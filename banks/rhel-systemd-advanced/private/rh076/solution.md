```bash
grep -n 'LEGACY_DRIFT_RH076' /etc/systemd/system/watch-bus.path
sed -i 's|LEGACY_DRIFT_RH076|PathChanged=/opt/watch/bus|g' /etc/systemd/system/watch-bus.path
cat /etc/systemd/system/watch-bus.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-bus.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
