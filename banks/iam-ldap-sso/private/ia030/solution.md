```bash
grep -n 'LEGACY_DRIFT_IA030' /etc/ldap/ldif/docs.ldif
sed -i 's|LEGACY_DRIFT_IA030|uid=docs,ou=users|g' /etc/ldap/ldif/docs.ldif
cat /etc/ldap/ldif/docs.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/docs.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA030`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
