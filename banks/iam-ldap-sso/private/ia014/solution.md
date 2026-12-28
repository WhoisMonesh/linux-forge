```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/bus.ldif
dn: uid=bus,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: bus
cn: bus
EOF
```
