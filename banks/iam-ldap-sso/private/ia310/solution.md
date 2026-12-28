```bash
grep -n 'LEGACY_DRIFT_IA310' /etc/pam.d/custom-meta
sed -i 's|LEGACY_DRIFT_IA310|service: meta|g' /etc/pam.d/custom-meta
cat /etc/pam.d/custom-meta
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-meta` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA310`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
