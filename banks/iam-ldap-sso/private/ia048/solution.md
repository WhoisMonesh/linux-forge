```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/hook.ldif
dn: uid=hook,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: hook
cn: hook
EOF
```
