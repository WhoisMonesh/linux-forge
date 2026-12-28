```bash
grep -n 'LEGACY_DRIFT_IA273' /etc/pam.d/custom-crm
sed -i 's|LEGACY_DRIFT_IA273|service: crm|g' /etc/pam.d/custom-crm
cat /etc/pam.d/custom-crm
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-crm` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA273`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
