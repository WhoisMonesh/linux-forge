```bash
grep -n 'LEGACY_DRIFT_IA271' /etc/pam.d/custom-cms
sed -i 's|LEGACY_DRIFT_IA271|service: cms|g' /etc/pam.d/custom-cms
cat /etc/pam.d/custom-cms
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-cms` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA271`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
