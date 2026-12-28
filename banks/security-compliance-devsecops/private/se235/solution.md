```bash
grep -n 'LEGACY_DRIFT_SE235' /etc/apparmor.d/local/hr
sed -i 's|LEGACY_DRIFT_SE235|/usr/local/bin/hr|g' /etc/apparmor.d/local/hr
cat /etc/apparmor.d/local/hr
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/hr` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE235`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
