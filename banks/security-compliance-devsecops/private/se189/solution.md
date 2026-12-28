```bash
grep -n 'LEGACY_DRIFT_SE189' /etc/apparmor.d/local/alert
sed -i 's|LEGACY_DRIFT_SE189|/usr/local/bin/alert|g' /etc/apparmor.d/local/alert
cat /etc/apparmor.d/local/alert
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/alert` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE189`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
