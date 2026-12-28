```bash
grep -n 'LEGACY_DRIFT_RH077' /etc/systemd/system/watch-cache.path
sed -i 's|LEGACY_DRIFT_RH077|PathChanged=/opt/watch/cache|g' /etc/systemd/system/watch-cache.path
cat /etc/systemd/system/watch-cache.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-cache.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
