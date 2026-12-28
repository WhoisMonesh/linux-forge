```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/fw.ldif
dn: uid=fw,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: fw
cn: fw
EOF
```
