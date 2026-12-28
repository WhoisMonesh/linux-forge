```bash
grep -n 'LEGACY_DRIFT_IA278' /etc/pam.d/custom-docs
sed -i 's|LEGACY_DRIFT_IA278|service: docs|g' /etc/pam.d/custom-docs
cat /etc/pam.d/custom-docs
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-docs` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA278`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
