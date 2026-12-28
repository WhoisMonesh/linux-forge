```bash
grep -n 'LEGACY_DRIFT_IA269' /etc/pam.d/custom-ci
sed -i 's|LEGACY_DRIFT_IA269|service: ci|g' /etc/pam.d/custom-ci
cat /etc/pam.d/custom-ci
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-ci` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA269`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
