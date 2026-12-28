```bash
grep -n 'LEGACY_DRIFT_IA027' /etc/ldap/ldif/data.ldif
sed -i 's|LEGACY_DRIFT_IA027|uid=data,ou=users|g' /etc/ldap/ldif/data.ldif
cat /etc/ldap/ldif/data.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/data.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA027`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
