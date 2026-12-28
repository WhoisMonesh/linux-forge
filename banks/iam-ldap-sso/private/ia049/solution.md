```bash
grep -n 'LEGACY_DRIFT_IA049' /etc/ldap/ldif/hr.ldif
sed -i 's|LEGACY_DRIFT_IA049|uid=hr,ou=users|g' /etc/ldap/ldif/hr.ldif
cat /etc/ldap/ldif/hr.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/hr.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA049`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
