```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/ci.ldif
dn: uid=ci,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: ci
cn: ci
EOF
```
