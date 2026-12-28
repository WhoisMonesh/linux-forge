```bash
grep -n 'LEGACY_DRIFT_IA058' /etc/ldap/ldif/log.ldif
sed -i 's|LEGACY_DRIFT_IA058|uid=log,ou=users|g' /etc/ldap/ldif/log.ldif
cat /etc/ldap/ldif/log.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/log.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA058`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
