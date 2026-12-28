```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/arch.ldif
dn: uid=arch,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: arch
cn: arch
EOF
```
