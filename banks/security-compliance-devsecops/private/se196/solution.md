```bash
grep -n 'LEGACY_DRIFT_SE196' /etc/apparmor.d/local/batch
sed -i 's|LEGACY_DRIFT_SE196|/usr/local/bin/batch|g' /etc/apparmor.d/local/batch
cat /etc/apparmor.d/local/batch
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/batch` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE196`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
