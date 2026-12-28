```bash
grep -n 'LEGACY_DRIFT_RH083' /etc/systemd/system/watch-ci.path
sed -i 's|LEGACY_DRIFT_RH083|PathChanged=/opt/watch/ci|g' /etc/systemd/system/watch-ci.path
cat /etc/systemd/system/watch-ci.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-ci.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
