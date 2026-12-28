```bash
grep -n 'LEGACY_DRIFT_IA283' /etc/pam.d/custom-fed
sed -i 's|LEGACY_DRIFT_IA283|service: fed|g' /etc/pam.d/custom-fed
cat /etc/pam.d/custom-fed
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-fed` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA283`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
