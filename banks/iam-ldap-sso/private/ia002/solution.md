```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/adm.ldif
dn: uid=adm,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: adm
cn: adm
EOF
```
