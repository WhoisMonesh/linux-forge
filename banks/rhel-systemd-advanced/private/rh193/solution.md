```bash
grep -n 'LEGACY_DRIFT_RH193' /etc/tmpfiles.d/auth.conf
sed -i 's|LEGACY_DRIFT_RH193|/run/auth|g' /etc/tmpfiles.d/auth.conf
cat /etc/tmpfiles.d/auth.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/auth.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH193`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
