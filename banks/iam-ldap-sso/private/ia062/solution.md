```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/meta.ldif
dn: uid=meta,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: meta
cn: meta
EOF
```
