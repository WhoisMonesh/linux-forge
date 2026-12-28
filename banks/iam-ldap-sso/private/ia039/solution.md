```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/flow.ldif
dn: uid=flow,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: flow
cn: flow
EOF
```
