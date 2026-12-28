```bash
grep -n 'LEGACY_DRIFT_IA286' /etc/pam.d/custom-flag
sed -i 's|LEGACY_DRIFT_IA286|service: flag|g' /etc/pam.d/custom-flag
cat /etc/pam.d/custom-flag
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-flag` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA286`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
