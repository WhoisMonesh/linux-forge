```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/git.ldif
dn: uid=git,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: git
cn: git
EOF
```
