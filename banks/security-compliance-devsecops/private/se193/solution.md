```bash
grep -n 'LEGACY_DRIFT_SE193' /etc/apparmor.d/local/auth
sed -i 's|LEGACY_DRIFT_SE193|/usr/local/bin/auth|g' /etc/apparmor.d/local/auth
cat /etc/apparmor.d/local/auth
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/auth` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE193`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
