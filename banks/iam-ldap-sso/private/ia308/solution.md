```bash
grep -n 'LEGACY_DRIFT_IA308' /etc/pam.d/custom-map
sed -i 's|LEGACY_DRIFT_IA308|service: map|g' /etc/pam.d/custom-map
cat /etc/pam.d/custom-map
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-map` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA308`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
