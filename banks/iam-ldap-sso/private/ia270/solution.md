```bash
grep -n 'LEGACY_DRIFT_IA270' /etc/pam.d/custom-cli
sed -i 's|LEGACY_DRIFT_IA270|service: cli|g' /etc/pam.d/custom-cli
cat /etc/pam.d/custom-cli
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-cli` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA270`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
