```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/boot.ldif
dn: uid=boot,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: boot
cn: boot
EOF
```
