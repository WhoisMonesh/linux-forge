```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/evt.ldif
dn: uid=evt,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: evt
cn: evt
EOF
```
