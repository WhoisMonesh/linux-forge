```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/fed.ldif
dn: uid=fed,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: fed
cn: fed
EOF
```
