```bash
grep -n 'LEGACY_DRIFT_IA291' /etc/pam.d/custom-git
sed -i 's|LEGACY_DRIFT_IA291|service: git|g' /etc/pam.d/custom-git
cat /etc/pam.d/custom-git
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-git` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA291`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
