```bash
grep -n 'LEGACY_DRIFT_IA032' /etc/ldap/ldif/etl.ldif
sed -i 's|LEGACY_DRIFT_IA032|uid=etl,ou=users|g' /etc/ldap/ldif/etl.ldif
cat /etc/ldap/ldif/etl.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/etl.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA032`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
