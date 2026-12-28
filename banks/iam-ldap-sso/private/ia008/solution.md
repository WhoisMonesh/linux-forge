```bash
grep -n 'LEGACY_DRIFT_IA008' /etc/ldap/ldif/auto.ldif
sed -i 's|LEGACY_DRIFT_IA008|uid=auto,ou=users|g' /etc/ldap/ldif/auto.ldif
cat /etc/ldap/ldif/auto.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/auto.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA008`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
