```bash
grep -n 'LEGACY_DRIFT_IA087' /etc/krb5.conf.d/crm.conf
sed -i 's|LEGACY_DRIFT_IA087|CRM.INTERNAL|g' /etc/krb5.conf.d/crm.conf
cat /etc/krb5.conf.d/crm.conf
```

**Root cause & fix:** The pre-staged file `/etc/krb5.conf.d/crm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA087`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
