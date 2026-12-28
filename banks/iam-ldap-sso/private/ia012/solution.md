```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/blob.ldif
dn: uid=blob,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: blob
cn: blob
EOF
```
