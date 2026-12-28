```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/dns.ldif
dn: uid=dns,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: dns
cn: dns
EOF
```
