```bash
grep -n 'LEGACY_DRIFT_RH086' /etc/systemd/system/watch-core.path
sed -i 's|LEGACY_DRIFT_RH086|PathChanged=/opt/watch/core|g' /etc/systemd/system/watch-core.path
cat /etc/systemd/system/watch-core.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-core.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
