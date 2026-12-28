```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/app.ldif
dn: uid=app,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: app
cn: app
EOF
```
