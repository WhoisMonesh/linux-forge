```bash
grep -n 'LEGACY_DRIFT_RH081' /etc/systemd/system/watch-cert.path
sed -i 's|LEGACY_DRIFT_RH081|PathChanged=/opt/watch/cert|g' /etc/systemd/system/watch-cert.path
cat /etc/systemd/system/watch-cert.path
```

**Root cause & fix:** The pre-staged file `/etc/systemd/system/watch-cert.path` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
