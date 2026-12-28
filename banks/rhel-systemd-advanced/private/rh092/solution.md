```bash
grep -n 'LEGACY_DRIFT_RH092' /etc/systemd/system/watch-docs.path
sed -i 's|LEGACY_DRIFT_RH092|PathChanged=/opt/watch/docs|g' /etc/systemd/system/watch-docs.path
cat /etc/systemd/system/watch-docs.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-docs.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH092`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
