```bash
grep -n 'LEGACY_DRIFT_IA012' /etc/ldap/ldif/blob.ldif
sed -i 's|LEGACY_DRIFT_IA012|uid=blob,ou=users|g' /etc/ldap/ldif/blob.ldif
cat /etc/ldap/ldif/blob.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/blob.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA012`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
