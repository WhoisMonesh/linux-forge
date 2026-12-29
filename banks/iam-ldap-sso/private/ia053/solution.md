```bash
grep -n 'cn=old_entry' /etc/ldap/ldif/ing.ldif
sed -i 's|cn=old_entry|uid=ing,ou=users|g' /etc/ldap/ldif/ing.ldif
cat /etc/ldap/ldif/ing.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/ing.ldif` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
