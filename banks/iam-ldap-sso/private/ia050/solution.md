```bash
grep -n 'cn=old_entry' /etc/ldap/ldif/iam.ldif
sed -i 's|cn=old_entry|uid=iam,ou=users|g' /etc/ldap/ldif/iam.ldif
cat /etc/ldap/ldif/iam.ldif
```

**Root cause & fix:** The pre-staged file `/etc/ldap/ldif/iam.ldif` contained a drifted/misconfigured value (`cn=old_entry`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
