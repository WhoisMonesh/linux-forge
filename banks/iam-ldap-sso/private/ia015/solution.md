```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/cache.ldif
dn: uid=cache,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: cache
cn: cache
EOF
```
