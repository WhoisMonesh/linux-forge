```bash
grep -n 'LEGACY_DRIFT_RH124' /etc/systemd/system/watch-meta.path
sed -i 's|LEGACY_DRIFT_RH124|PathChanged=/opt/watch/meta|g' /etc/systemd/system/watch-meta.path
cat /etc/systemd/system/watch-meta.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-meta.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH124`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
