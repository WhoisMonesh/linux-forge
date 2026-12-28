```bash
grep -n 'LEGACY_DRIFT_RH211' /etc/tmpfiles.d/crm.conf
sed -i 's|LEGACY_DRIFT_RH211|/run/crm|g' /etc/tmpfiles.d/crm.conf
cat /etc/tmpfiles.d/crm.conf
```

**Root cause & fix:** The pre-staged file `/etc/tmpfiles.d/crm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_RH211`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
