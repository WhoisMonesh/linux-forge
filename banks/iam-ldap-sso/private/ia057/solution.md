```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/kiosk.ldif
dn: uid=kiosk,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: kiosk
cn: kiosk
EOF
```
