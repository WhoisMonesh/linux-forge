```bash
grep -n 'LEGACY_DRIFT_IA010' /etc/ldap/ldif/batch.ldif
sed -i 's|LEGACY_DRIFT_IA010|uid=batch,ou=users|g' /etc/ldap/ldif/batch.ldif
cat /etc/ldap/ldif/batch.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/batch.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA010`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
