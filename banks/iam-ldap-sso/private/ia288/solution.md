```bash
grep -n 'LEGACY_DRIFT_IA288' /etc/pam.d/custom-form
sed -i 's|LEGACY_DRIFT_IA288|service: form|g' /etc/pam.d/custom-form
cat /etc/pam.d/custom-form
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-form` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA288`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
