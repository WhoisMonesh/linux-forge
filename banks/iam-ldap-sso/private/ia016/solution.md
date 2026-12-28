```bash
grep -n 'LEGACY_DRIFT_IA016' /etc/ldap/ldif/calc.ldif
sed -i 's|LEGACY_DRIFT_IA016|uid=calc,ou=users|g' /etc/ldap/ldif/calc.ldif
cat /etc/ldap/ldif/calc.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/calc.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA016`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
