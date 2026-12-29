```bash
grep -n 'cn=old_entry' /etc/ldap/ldif/geo.ldif
sed -i 's|cn=old_entry|uid=geo,ou=users|g' /etc/ldap/ldif/geo.ldif
cat /etc/ldap/ldif/geo.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/geo.ldif` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
