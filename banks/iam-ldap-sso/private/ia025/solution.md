```bash
grep -n 'cn=old_entry' /etc/ldap/ldif/crm.ldif
sed -i 's|cn=old_entry|uid=crm,ou=users|g' /etc/ldap/ldif/crm.ldif
cat /etc/ldap/ldif/crm.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/crm.ldif` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
