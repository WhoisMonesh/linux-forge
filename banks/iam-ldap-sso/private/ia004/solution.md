```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/api.ldif
dn: uid=api,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: api
cn: api
EOF
```
