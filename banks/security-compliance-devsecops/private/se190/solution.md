```bash
grep -n 'LEGACY_DRIFT_SE190' /etc/apparmor.d/local/api
sed -i 's|LEGACY_DRIFT_SE190|/usr/local/bin/api|g' /etc/apparmor.d/local/api
cat /etc/apparmor.d/local/api
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/api` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE190`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
