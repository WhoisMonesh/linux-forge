```bash
grep -n 'LEGACY_DRIFT_IA009' /etc/ldap/ldif/bak.ldif
sed -i 's|LEGACY_DRIFT_IA009|uid=bak,ou=users|g' /etc/ldap/ldif/bak.ldif
cat /etc/ldap/ldif/bak.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/bak.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA009`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
