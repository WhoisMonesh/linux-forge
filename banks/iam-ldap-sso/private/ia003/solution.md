```bash
grep -n 'LEGACY_DRIFT_IA003' /etc/ldap/ldif/alert.ldif
sed -i 's|LEGACY_DRIFT_IA003|uid=alert,ou=users|g' /etc/ldap/ldif/alert.ldif
cat /etc/ldap/ldif/alert.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/alert.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA003`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
