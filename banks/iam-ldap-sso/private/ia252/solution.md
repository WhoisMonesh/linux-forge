```bash
grep -n 'LEGACY_DRIFT_IA252' /etc/pam.d/custom-api
sed -i 's|LEGACY_DRIFT_IA252|service: api|g' /etc/pam.d/custom-api
cat /etc/pam.d/custom-api
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-api` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA252`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
