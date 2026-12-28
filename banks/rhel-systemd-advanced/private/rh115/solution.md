```bash
grep -n 'LEGACY_DRIFT_RH115' /etc/systemd/system/watch-ing.path
sed -i 's|LEGACY_DRIFT_RH115|PathChanged=/opt/watch/ing|g' /etc/systemd/system/watch-ing.path
cat /etc/systemd/system/watch-ing.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-ing.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH115`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
