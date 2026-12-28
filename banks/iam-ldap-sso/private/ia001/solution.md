```bash
grep -n 'LEGACY_DRIFT_IA001' /etc/ldap/ldif/acct.ldif
sed -i 's|LEGACY_DRIFT_IA001|uid=acct,ou=users|g' /etc/ldap/ldif/acct.ldif
cat /etc/ldap/ldif/acct.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/acct.ldif` contained a drifted/misconfigured value (`LEGACY_DRIFT_IA001`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
