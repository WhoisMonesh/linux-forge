```bash
grep -n 'LEGACY_DRIFT_IA038' /etc/ldap/ldif/flag.ldif
sed -i 's|LEGACY_DRIFT_IA038|uid=flag,ou=users|g' /etc/ldap/ldif/flag.ldif
cat /etc/ldap/ldif/flag.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/flag.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA038`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
