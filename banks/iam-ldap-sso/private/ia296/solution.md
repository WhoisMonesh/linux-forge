```bash
grep -n 'LEGACY_DRIFT_IA296' /etc/pam.d/custom-hook
sed -i 's|LEGACY_DRIFT_IA296|service: hook|g' /etc/pam.d/custom-hook
cat /etc/pam.d/custom-hook
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-hook` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA296`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
