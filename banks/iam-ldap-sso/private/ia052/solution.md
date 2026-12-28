```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/img.ldif
dn: uid=img,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: img
cn: img
EOF
```
