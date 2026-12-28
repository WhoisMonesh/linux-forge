```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/batch.ldif
dn: uid=batch,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: batch
cn: batch
EOF
```
