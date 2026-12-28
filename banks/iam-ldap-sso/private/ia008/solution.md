```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/auto.ldif
dn: uid=auto,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: auto
cn: auto
EOF
```
