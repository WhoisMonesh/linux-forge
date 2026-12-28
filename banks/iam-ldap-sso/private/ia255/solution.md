```bash
grep -n 'LEGACY_DRIFT_IA255' /etc/pam.d/custom-auth
sed -i 's|LEGACY_DRIFT_IA255|service: auth|g' /etc/pam.d/custom-auth
cat /etc/pam.d/custom-auth
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-auth` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA255`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
