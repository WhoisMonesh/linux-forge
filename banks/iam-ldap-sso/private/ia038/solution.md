```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/flag.ldif
dn: uid=flag,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: flag
cn: flag
EOF
```
