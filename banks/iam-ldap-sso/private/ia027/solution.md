```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/data.ldif
dn: uid=data,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: data
cn: data
EOF
```
