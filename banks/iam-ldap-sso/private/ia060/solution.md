```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/map.ldif
dn: uid=map,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: map
cn: map
EOF
```
