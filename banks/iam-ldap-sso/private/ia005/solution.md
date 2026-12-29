```bash
grep -n 'cn=old_entry' /etc/ldap/ldif/app.ldif
sed -i 's|cn=old_entry|uid=app,ou=users|g' /etc/ldap/ldif/app.ldif
cat /etc/ldap/ldif/app.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/app.ldif` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
