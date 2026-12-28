```bash
grep -n 'LEGACY_DRIFT_IA267' /etc/pam.d/custom-cert
sed -i 's|LEGACY_DRIFT_IA267|service: cert|g' /etc/pam.d/custom-cert
cat /etc/pam.d/custom-cert
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-cert` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA267`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
