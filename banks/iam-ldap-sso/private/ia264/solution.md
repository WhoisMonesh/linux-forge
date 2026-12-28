```bash
grep -n 'LEGACY_DRIFT_IA264' /etc/pam.d/custom-calc
sed -i 's|LEGACY_DRIFT_IA264|service: calc|g' /etc/pam.d/custom-calc
cat /etc/pam.d/custom-calc
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-calc` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA264`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
