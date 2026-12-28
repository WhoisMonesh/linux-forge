```bash
grep -n 'LEGACY_DRIFT_IA300' /etc/pam.d/custom-img
sed -i 's|LEGACY_DRIFT_IA300|service: img|g' /etc/pam.d/custom-img
cat /etc/pam.d/custom-img
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-img` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA300`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
