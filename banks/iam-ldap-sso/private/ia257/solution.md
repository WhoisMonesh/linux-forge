```bash
grep -n 'LEGACY_DRIFT_IA257' /etc/pam.d/custom-bak
sed -i 's|LEGACY_DRIFT_IA257|service: bak|g' /etc/pam.d/custom-bak
cat /etc/pam.d/custom-bak
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-bak` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA257`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
