```bash
grep -n 'LEGACY_DRIFT_IA054' /etc/ldap/ldif/inv.ldif
sed -i 's|LEGACY_DRIFT_IA054|uid=inv,ou=users|g' /etc/ldap/ldif/inv.ldif
cat /etc/ldap/ldif/inv.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/inv.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA054`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
