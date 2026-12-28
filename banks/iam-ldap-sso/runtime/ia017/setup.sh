#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/cart.ldif
# Directory Service LDIF entry (cart.ldif | ia017)
version: 1
dn: LEGACY_DRIFT_IA017,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: cart
cn: cart
EOF
