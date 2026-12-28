```bash
grep -n 'LEGACY_DRIFT_RH097' /etc/systemd/system/watch-fed.path
sed -i 's|LEGACY_DRIFT_RH097|PathChanged=/opt/watch/fed|g' /etc/systemd/system/watch-fed.path
cat /etc/systemd/system/watch-fed.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-fed.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
