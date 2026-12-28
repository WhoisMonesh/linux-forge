```bash
grep -n 'LEGACY_DRIFT_IA292' /etc/pam.d/custom-gql
sed -i 's|LEGACY_DRIFT_IA292|service: gql|g' /etc/pam.d/custom-gql
cat /etc/pam.d/custom-gql
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-gql` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA292`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
