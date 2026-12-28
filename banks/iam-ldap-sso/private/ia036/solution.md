```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/file.ldif
dn: uid=file,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: file
cn: file
EOF
```
