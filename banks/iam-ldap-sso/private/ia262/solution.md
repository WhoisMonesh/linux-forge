```bash
grep -n 'LEGACY_DRIFT_IA262' /etc/pam.d/custom-bus
sed -i 's|LEGACY_DRIFT_IA262|service: bus|g' /etc/pam.d/custom-bus
cat /etc/pam.d/custom-bus
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-bus` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA262`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
