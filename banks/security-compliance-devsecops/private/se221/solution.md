```bash
grep -n 'LEGACY_DRIFT_SE221' /etc/apparmor.d/local/fed
sed -i 's|LEGACY_DRIFT_SE221|/usr/local/bin/fed|g' /etc/apparmor.d/local/fed
cat /etc/apparmor.d/local/fed
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/fed` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE221`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
