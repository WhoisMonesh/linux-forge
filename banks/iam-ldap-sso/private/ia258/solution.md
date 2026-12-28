```bash
grep -n 'LEGACY_DRIFT_IA258' /etc/pam.d/custom-batch
sed -i 's|LEGACY_DRIFT_IA258|service: batch|g' /etc/pam.d/custom-batch
cat /etc/pam.d/custom-batch
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-batch` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA258`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
