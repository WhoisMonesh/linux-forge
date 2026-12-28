```bash
grep -n 'LEGACY_DRIFT_SE202' /etc/apparmor.d/local/calc
sed -i 's|LEGACY_DRIFT_SE202|/usr/local/bin/calc|g' /etc/apparmor.d/local/calc
cat /etc/apparmor.d/local/calc
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/calc` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE202`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
