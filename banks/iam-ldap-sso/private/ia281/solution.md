```bash
grep -n 'LEGACY_DRIFT_IA281' /etc/pam.d/custom-evt
sed -i 's|LEGACY_DRIFT_IA281|service: evt|g' /etc/pam.d/custom-evt
cat /etc/pam.d/custom-evt
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-evt` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA281`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
