```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/key.ldif
dn: uid=key,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: key
cn: key
EOF
```
