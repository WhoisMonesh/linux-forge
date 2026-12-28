```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/hr.ldif
dn: uid=hr,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: hr
cn: hr
EOF
```
