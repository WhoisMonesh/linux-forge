```bash
grep -n 'LEGACY_DRIFT_IA251' /etc/pam.d/custom-alert
sed -i 's|LEGACY_DRIFT_IA251|service: alert|g' /etc/pam.d/custom-alert
cat /etc/pam.d/custom-alert
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-alert` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA251`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
