```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/grpc.ldif
dn: uid=grpc,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: grpc
cn: grpc
EOF
```
