#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/bill.ldif
# Directory Service LDIF entry (bill.ldif | ia011)
version: 1
dn: LEGACY_DRIFT_IA011,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: bill
cn: bill
EOF
