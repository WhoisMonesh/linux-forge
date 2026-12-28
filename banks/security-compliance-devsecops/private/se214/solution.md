```bash
grep -n 'LEGACY_DRIFT_SE214' /etc/apparmor.d/local/db
sed -i 's|LEGACY_DRIFT_SE214|/usr/local/bin/db|g' /etc/apparmor.d/local/db
cat /etc/apparmor.d/local/db
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/db` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE214`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
