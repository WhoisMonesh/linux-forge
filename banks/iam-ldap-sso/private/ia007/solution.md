```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/auth.ldif
dn: uid=auth,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: auth
cn: auth
EOF
```
