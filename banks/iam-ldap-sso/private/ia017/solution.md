```bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/cart.ldif
dn: uid=cart,ou=users,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: cart
cn: cart
EOF
```
