```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/edge.ldif
dn: uid=edge,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: edge
cn: edge
EOF
```
