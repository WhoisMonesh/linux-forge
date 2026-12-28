```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/etl.ldif
dn: uid=etl,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: etl
cn: etl
EOF
```
