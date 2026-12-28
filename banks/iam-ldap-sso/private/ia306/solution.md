```bash
grep -n 'LEGACY_DRIFT_IA306' /etc/pam.d/custom-log
sed -i 's|LEGACY_DRIFT_IA306|service: log|g' /etc/pam.d/custom-log
cat /etc/pam.d/custom-log
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-log` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA306`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
