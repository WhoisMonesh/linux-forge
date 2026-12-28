```bash
grep -n 'LEGACY_DRIFT_SE239' /etc/apparmor.d/local/ing
sed -i 's|LEGACY_DRIFT_SE239|/usr/local/bin/ing|g' /etc/apparmor.d/local/ing
cat /etc/apparmor.d/local/ing
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/ing` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE239`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
