```bash
grep -n 'LEGACY_DRIFT_IA031' /etc/ldap/ldif/edge.ldif
sed -i 's|LEGACY_DRIFT_IA031|uid=edge,ou=users|g' /etc/ldap/ldif/edge.ldif
cat /etc/ldap/ldif/edge.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/edge.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA031`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
