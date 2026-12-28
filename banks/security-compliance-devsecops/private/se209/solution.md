```bash
grep -n 'LEGACY_DRIFT_SE209' /etc/apparmor.d/local/cms
sed -i 's|LEGACY_DRIFT_SE209|/usr/local/bin/cms|g' /etc/apparmor.d/local/cms
cat /etc/apparmor.d/local/cms
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/cms` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE209`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
