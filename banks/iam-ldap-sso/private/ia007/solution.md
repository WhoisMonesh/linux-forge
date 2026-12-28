```bash
grep -n 'LEGACY_DRIFT_IA007' /etc/ldap/ldif/auth.ldif
sed -i 's|LEGACY_DRIFT_IA007|uid=auth,ou=users|g' /etc/ldap/ldif/auth.ldif
cat /etc/ldap/ldif/auth.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/auth.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA007`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
