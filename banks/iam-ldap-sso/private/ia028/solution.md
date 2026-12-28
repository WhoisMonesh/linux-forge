```bash
grep -n 'LEGACY_DRIFT_IA028' /etc/ldap/ldif/db.ldif
sed -i 's|LEGACY_DRIFT_IA028|uid=db,ou=users|g' /etc/ldap/ldif/db.ldif
cat /etc/ldap/ldif/db.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/db.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA028`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
