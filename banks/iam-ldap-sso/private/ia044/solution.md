```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/gql.ldif
dn: uid=gql,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: gql
cn: gql
EOF
```
