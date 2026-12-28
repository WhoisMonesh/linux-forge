#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/bak.ldif
# Directory Service LDIF entry (bak.ldif | ia009)
version: 1
dn: LEGACY_DRIFT_IA009,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: bak
cn: bak
EOF
