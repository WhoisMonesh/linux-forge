```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/geo.ldif
dn: uid=geo,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: geo
cn: geo
EOF
```
