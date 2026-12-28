```bash
grep -n 'LEGACY_DRIFT_SE211' /etc/apparmor.d/local/crm
sed -i 's|LEGACY_DRIFT_SE211|/usr/local/bin/crm|g' /etc/apparmor.d/local/crm
cat /etc/apparmor.d/local/crm
```

**Root cause & fix:** The pre-staged file `/etc/apparmor.d/local/crm` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE211`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
