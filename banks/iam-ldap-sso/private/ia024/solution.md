```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/core.ldif
dn: uid=core,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: core
cn: core
EOF
```
