```bash
grep -n 'cn=old_entry' /etc/ldap/ldif/api.ldif
sed -i 's|cn=old_entry|uid=api,ou=users|g' /etc/ldap/ldif/api.ldif
cat /etc/ldap/ldif/api.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/api.ldif` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
