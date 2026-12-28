```bash
grep -n 'LEGACY_DRIFT_IA024' /etc/ldap/ldif/core.ldif
sed -i 's|LEGACY_DRIFT_IA024|uid=core,ou=users|g' /etc/ldap/ldif/core.ldif
cat /etc/ldap/ldif/core.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/core.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA024`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
