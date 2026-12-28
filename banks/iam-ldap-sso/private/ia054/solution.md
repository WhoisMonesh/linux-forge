```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/inv.ldif
dn: uid=inv,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: inv
cn: inv
EOF
```
