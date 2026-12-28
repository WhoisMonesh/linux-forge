```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/bak.ldif
dn: uid=bak,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: bak
cn: bak
EOF
```
