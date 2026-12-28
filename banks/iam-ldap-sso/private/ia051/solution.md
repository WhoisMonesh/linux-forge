```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/idx.ldif
dn: uid=idx,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: idx
cn: idx
EOF
```
