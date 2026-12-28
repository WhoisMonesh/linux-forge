```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/calc.ldif
dn: uid=calc,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: calc
cn: calc
EOF
```
