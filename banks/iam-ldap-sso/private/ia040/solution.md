```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/form.ldif
dn: uid=form,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: form
cn: form
EOF
```
