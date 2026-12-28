```bash
grep -n 'LEGACY_DRIFT_IA035' /etc/ldap/ldif/fed.ldif
sed -i 's|LEGACY_DRIFT_IA035|uid=fed,ou=users|g' /etc/ldap/ldif/fed.ldif
cat /etc/ldap/ldif/fed.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/fed.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA035`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
