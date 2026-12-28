```bash
grep -n 'LEGACY_DRIFT_IA025' /etc/ldap/ldif/crm.ldif
sed -i 's|LEGACY_DRIFT_IA025|uid=crm,ou=users|g' /etc/ldap/ldif/crm.ldif
cat /etc/ldap/ldif/crm.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/crm.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA025`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
