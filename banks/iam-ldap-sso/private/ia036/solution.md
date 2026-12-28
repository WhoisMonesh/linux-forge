```bash
grep -n 'LEGACY_DRIFT_IA036' /etc/ldap/ldif/file.ldif
sed -i 's|LEGACY_DRIFT_IA036|uid=file,ou=users|g' /etc/ldap/ldif/file.ldif
cat /etc/ldap/ldif/file.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/file.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA036`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
