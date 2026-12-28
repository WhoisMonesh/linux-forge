```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/ha.ldif
dn: uid=ha,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: ha
cn: ha
EOF
```
