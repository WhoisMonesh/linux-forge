```bash
grep -n 'LEGACY_DRIFT_IA002' /etc/ldap/ldif/adm.ldif
sed -i 's|LEGACY_DRIFT_IA002|uid=adm,ou=users|g' /etc/ldap/ldif/adm.ldif
cat /etc/ldap/ldif/adm.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/adm.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA002`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
