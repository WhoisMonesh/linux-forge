```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/cli.ldif
dn: uid=cli,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: cli
cn: cli
EOF
```
