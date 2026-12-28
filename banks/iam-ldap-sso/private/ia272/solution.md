```bash
grep -n 'LEGACY_DRIFT_IA272' /etc/pam.d/custom-core
sed -i 's|LEGACY_DRIFT_IA272|service: core|g' /etc/pam.d/custom-core
cat /etc/pam.d/custom-core
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-core` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA272`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
