```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/bill.ldif
dn: uid=bill,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: bill
cn: bill
EOF
```
