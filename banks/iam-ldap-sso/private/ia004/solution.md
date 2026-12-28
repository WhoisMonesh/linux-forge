```bash
grep -n 'LEGACY_DRIFT_IA004' /etc/ldap/ldif/api.ldif
sed -i 's|LEGACY_DRIFT_IA004|uid=api,ou=users|g' /etc/ldap/ldif/api.ldif
cat /etc/ldap/ldif/api.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/api.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA004`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
