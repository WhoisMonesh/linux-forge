```bash
grep -n 'LEGACY_DRIFT_RH071' /etc/systemd/system/watch-bak.path
sed -i 's|LEGACY_DRIFT_RH071|PathChanged=/opt/watch/bak|g' /etc/systemd/system/watch-bak.path
cat /etc/systemd/system/watch-bak.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-bak.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH071`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
