```bash
grep -n 'LEGACY_DRIFT_IA260' /etc/pam.d/custom-blob
sed -i 's|LEGACY_DRIFT_IA260|service: blob|g' /etc/pam.d/custom-blob
cat /etc/pam.d/custom-blob
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-blob` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA260`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
