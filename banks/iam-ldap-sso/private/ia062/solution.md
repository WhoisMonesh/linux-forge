```bash
grep -n 'LEGACY_DRIFT_IA062' /etc/ldap/ldif/meta.ldif
sed -i 's|LEGACY_DRIFT_IA062|uid=meta,ou=users|g' /etc/ldap/ldif/meta.ldif
cat /etc/ldap/ldif/meta.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/meta.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA062`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
