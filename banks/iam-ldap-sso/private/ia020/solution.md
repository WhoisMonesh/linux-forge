```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/chat.ldif
dn: uid=chat,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: chat
cn: chat
EOF
```
