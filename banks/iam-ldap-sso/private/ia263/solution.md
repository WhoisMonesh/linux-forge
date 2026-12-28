```bash
grep -n 'LEGACY_DRIFT_IA263' /etc/pam.d/custom-cache
sed -i 's|LEGACY_DRIFT_IA263|service: cache|g' /etc/pam.d/custom-cache
cat /etc/pam.d/custom-cache
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-cache` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA263`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
