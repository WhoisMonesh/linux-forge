```bash
grep -n 'LEGACY_DRIFT_IA285' /etc/pam.d/custom-fin
sed -i 's|LEGACY_DRIFT_IA285|service: fin|g' /etc/pam.d/custom-fin
cat /etc/pam.d/custom-fin
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-fin` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA285`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
