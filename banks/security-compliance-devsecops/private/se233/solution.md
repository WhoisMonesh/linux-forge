```bash
grep -n 'LEGACY_DRIFT_SE233' /etc/apparmor.d/local/ha
sed -i 's|LEGACY_DRIFT_SE233|/usr/local/bin/ha|g' /etc/apparmor.d/local/ha
cat /etc/apparmor.d/local/ha
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/ha` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE233`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
