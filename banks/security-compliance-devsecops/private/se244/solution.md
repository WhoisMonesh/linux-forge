```bash
grep -n 'LEGACY_DRIFT_SE244' /etc/apparmor.d/local/log
sed -i 's|LEGACY_DRIFT_SE244|/usr/local/bin/log|g' /etc/apparmor.d/local/log
cat /etc/apparmor.d/local/log
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/log` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE244`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
