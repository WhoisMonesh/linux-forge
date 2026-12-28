```bash
grep -n 'LEGACY_DRIFT_IA051' /etc/ldap/ldif/idx.ldif
sed -i 's|LEGACY_DRIFT_IA051|uid=idx,ou=users|g' /etc/ldap/ldif/idx.ldif
cat /etc/ldap/ldif/idx.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/idx.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA051`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
