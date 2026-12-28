#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/geo.ldif
# Directory Service LDIF entry (geo.ldif | ia042)
version: 1
dn: LEGACY_DRIFT_IA042,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: geo
cn: geo
EOF
