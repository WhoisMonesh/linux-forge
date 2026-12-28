```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/docs.ldif
dn: uid=docs,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: docs
cn: docs
EOF
```
