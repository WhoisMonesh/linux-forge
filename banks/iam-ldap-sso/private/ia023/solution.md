```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/cms.ldif
dn: uid=cms,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: cms
cn: cms
EOF
```
