```bash
grep -n 'LEGACY_DRIFT_IA250' /etc/pam.d/custom-adm
sed -i 's|LEGACY_DRIFT_IA250|service: adm|g' /etc/pam.d/custom-adm
cat /etc/pam.d/custom-adm
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-adm` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA250`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
