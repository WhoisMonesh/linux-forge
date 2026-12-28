```bash
grep -n 'LEGACY_DRIFT_IA304' /etc/pam.d/custom-key
sed -i 's|LEGACY_DRIFT_IA304|service: key|g' /etc/pam.d/custom-key
cat /etc/pam.d/custom-key
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-key` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA304`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
