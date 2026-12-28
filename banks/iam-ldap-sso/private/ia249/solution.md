```bash
grep -n 'LEGACY_DRIFT_IA249' /etc/pam.d/custom-acct
sed -i 's|LEGACY_DRIFT_IA249|service: acct|g' /etc/pam.d/custom-acct
cat /etc/pam.d/custom-acct
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-acct` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA249`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
