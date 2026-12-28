```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/ing.ldif
dn: uid=ing,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: ing
cn: ing
EOF
```
