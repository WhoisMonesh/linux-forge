```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/iam.ldif
dn: uid=iam,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: iam
cn: iam
EOF
```
