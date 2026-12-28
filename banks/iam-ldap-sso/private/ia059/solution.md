```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/mail.ldif
dn: uid=mail,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: mail
cn: mail
EOF
```
