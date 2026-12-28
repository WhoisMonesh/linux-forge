```bash
grep -n 'LEGACY_DRIFT_IA254' /etc/pam.d/custom-arch
sed -i 's|LEGACY_DRIFT_IA254|service: arch|g' /etc/pam.d/custom-arch
cat /etc/pam.d/custom-arch
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-arch` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA254`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
