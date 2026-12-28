```bash
grep -n 'LEGACY_DRIFT_IA302' /etc/pam.d/custom-inv
sed -i 's|LEGACY_DRIFT_IA302|service: inv|g' /etc/pam.d/custom-inv
cat /etc/pam.d/custom-inv
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-inv` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA302`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
