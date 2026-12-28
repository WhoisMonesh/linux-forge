```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/log.ldif
dn: uid=log,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: log
cn: log
EOF
```
