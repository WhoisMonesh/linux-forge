```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/crm.ldif
dn: uid=crm,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: crm
cn: crm
EOF
```
