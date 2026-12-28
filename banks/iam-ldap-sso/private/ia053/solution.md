```bash
grep -n 'LEGACY_DRIFT_IA053' /etc/ldap/ldif/ing.ldif
sed -i 's|LEGACY_DRIFT_IA053|uid=ing,ou=users|g' /etc/ldap/ldif/ing.ldif
cat /etc/ldap/ldif/ing.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/ing.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA053`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
