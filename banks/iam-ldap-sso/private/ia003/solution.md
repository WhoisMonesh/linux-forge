```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/alert.ldif
dn: uid=alert,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: alert
cn: alert
EOF
```
