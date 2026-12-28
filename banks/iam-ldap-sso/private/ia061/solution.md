```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/mesh.ldif
dn: uid=mesh,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: mesh
cn: mesh
EOF
```
