```bash
grep -n 'LEGACY_DRIFT_IA301' /etc/pam.d/custom-ing
sed -i 's|LEGACY_DRIFT_IA301|service: ing|g' /etc/pam.d/custom-ing
cat /etc/pam.d/custom-ing
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-ing` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA301`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
