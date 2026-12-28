```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/cert.ldif
dn: uid=cert,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: cert
cn: cert
EOF
```
