```bash
grep -n 'LEGACY_DRIFT_IA044' /etc/ldap/ldif/gql.ldif
sed -i 's|LEGACY_DRIFT_IA044|uid=gql,ou=users|g' /etc/ldap/ldif/gql.ldif
cat /etc/ldap/ldif/gql.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/gql.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA044`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
