```bash
grep -n 'LEGACY_DRIFT_IA266' /etc/pam.d/custom-cdn
sed -i 's|LEGACY_DRIFT_IA266|service: cdn|g' /etc/pam.d/custom-cdn
cat /etc/pam.d/custom-cdn
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-cdn` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA266`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
