```bash
grep -n 'LEGACY_DRIFT_IA297' /etc/pam.d/custom-hr
sed -i 's|LEGACY_DRIFT_IA297|service: hr|g' /etc/pam.d/custom-hr
cat /etc/pam.d/custom-hr
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-hr` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA297`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
