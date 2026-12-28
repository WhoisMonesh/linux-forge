```bash
grep -n 'LEGACY_DRIFT_SE226' /etc/apparmor.d/local/form
sed -i 's|LEGACY_DRIFT_SE226|/usr/local/bin/form|g' /etc/apparmor.d/local/form
cat /etc/apparmor.d/local/form
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/form` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE226`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
