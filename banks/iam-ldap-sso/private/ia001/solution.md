```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/acct.ldif
dn: uid=acct,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: acct
cn: acct
EOF
```
