```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/cdn.ldif
dn: uid=cdn,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: cdn
cn: cdn
EOF
```
