```bash
grep -n 'LEGACY_DRIFT_IA299' /etc/pam.d/custom-idx
sed -i 's|LEGACY_DRIFT_IA299|service: idx|g' /etc/pam.d/custom-idx
cat /etc/pam.d/custom-idx
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-idx` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA299`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
