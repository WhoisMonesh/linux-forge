```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/gw.ldif
dn: uid=gw,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: gw
cn: gw
EOF
```
