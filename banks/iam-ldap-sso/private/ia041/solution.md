```bash
grep -n 'LEGACY_DRIFT_IA041' /etc/ldap/ldif/fw.ldif
sed -i 's|LEGACY_DRIFT_IA041|uid=fw,ou=users|g' /etc/ldap/ldif/fw.ldif
cat /etc/ldap/ldif/fw.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/fw.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA041`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
