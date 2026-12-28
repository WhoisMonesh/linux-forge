```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/fin.ldif
dn: uid=fin,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: fin
cn: fin
EOF
```
