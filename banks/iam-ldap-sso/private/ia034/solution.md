```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/exp.ldif
dn: uid=exp,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: exp
cn: exp
EOF
```
