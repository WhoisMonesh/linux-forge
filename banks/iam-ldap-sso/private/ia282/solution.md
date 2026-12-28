```bash
grep -n 'LEGACY_DRIFT_IA282' /etc/pam.d/custom-exp
sed -i 's|LEGACY_DRIFT_IA282|service: exp|g' /etc/pam.d/custom-exp
cat /etc/pam.d/custom-exp
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-exp` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA282`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
