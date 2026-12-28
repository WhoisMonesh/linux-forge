```bash
grep -n 'LEGACY_DRIFT_IA047' /etc/ldap/ldif/ha.ldif
sed -i 's|LEGACY_DRIFT_IA047|uid=ha,ou=users|g' /etc/ldap/ldif/ha.ldif
cat /etc/ldap/ldif/ha.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/ha.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA047`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
