```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/db.ldif
dn: uid=db,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: db
cn: db
EOF
```
