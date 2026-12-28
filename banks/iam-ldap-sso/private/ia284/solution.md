```bash
grep -n 'LEGACY_DRIFT_IA284' /etc/pam.d/custom-file
sed -i 's|LEGACY_DRIFT_IA284|service: file|g' /etc/pam.d/custom-file
cat /etc/pam.d/custom-file
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-file` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA284`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
