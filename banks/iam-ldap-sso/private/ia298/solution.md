```bash
grep -n 'LEGACY_DRIFT_IA298' /etc/pam.d/custom-iam
sed -i 's|LEGACY_DRIFT_IA298|service: iam|g' /etc/pam.d/custom-iam
cat /etc/pam.d/custom-iam
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-iam` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA298`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
