```bash
grep -n 'LEGACY_DRIFT_IA287' /etc/pam.d/custom-flow
sed -i 's|LEGACY_DRIFT_IA287|service: flow|g' /etc/pam.d/custom-flow
cat /etc/pam.d/custom-flow
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-flow` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA287`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
