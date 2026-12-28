```bash
grep -n 'LEGACY_DRIFT_SE238' /etc/apparmor.d/local/img
sed -i 's|LEGACY_DRIFT_SE238|/usr/local/bin/img|g' /etc/apparmor.d/local/img
cat /etc/apparmor.d/local/img
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/img` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE238`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
