```bash
grep -n 'LEGACY_DRIFT_IA037' /etc/ldap/ldif/fin.ldif
sed -i 's|LEGACY_DRIFT_IA037|uid=fin,ou=users|g' /etc/ldap/ldif/fin.ldif
cat /etc/ldap/ldif/fin.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/fin.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA037`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
