```bash
grep -n 'LEGACY_DRIFT_RH089' /etc/systemd/system/watch-data.path
sed -i 's|LEGACY_DRIFT_RH089|PathChanged=/opt/watch/data|g' /etc/systemd/system/watch-data.path
cat /etc/systemd/system/watch-data.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-data.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
