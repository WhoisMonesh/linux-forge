```bash
grep -n 'LEGACY_DRIFT_RH118' /etc/systemd/system/watch-key.path
sed -i 's|LEGACY_DRIFT_RH118|PathChanged=/opt/watch/key|g' /etc/systemd/system/watch-key.path
cat /etc/systemd/system/watch-key.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-key.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH118`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
