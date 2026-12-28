```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/cron.ldif
dn: uid=cron,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: cron
cn: cron
EOF
```
