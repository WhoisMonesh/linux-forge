```bash
grep -n 'LEGACY_DRIFT_IA275' /etc/pam.d/custom-data
sed -i 's|LEGACY_DRIFT_IA275|service: data|g' /etc/pam.d/custom-data
cat /etc/pam.d/custom-data
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-data` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA275`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
