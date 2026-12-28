```bash
grep -n 'LEGACY_DRIFT_IA294' /etc/pam.d/custom-gw
sed -i 's|LEGACY_DRIFT_IA294|service: gw|g' /etc/pam.d/custom-gw
cat /etc/pam.d/custom-gw
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-gw` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA294`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
