```bash
grep -n 'LEGACY_DRIFT_IA259' /etc/pam.d/custom-bill
sed -i 's|LEGACY_DRIFT_IA259|service: bill|g' /etc/pam.d/custom-bill
cat /etc/pam.d/custom-bill
```

**Root cause & fix:** The pre-staged file `/etc/pam.d/custom-bill` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA259`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
