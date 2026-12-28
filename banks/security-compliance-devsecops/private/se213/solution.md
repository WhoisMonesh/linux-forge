```bash
grep -n 'LEGACY_DRIFT_SE213' /etc/apparmor.d/local/data
sed -i 's|LEGACY_DRIFT_SE213|/usr/local/bin/data|g' /etc/apparmor.d/local/data
cat /etc/apparmor.d/local/data
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/data` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE213`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
