#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/map.ldif
# Directory Service LDIF entry (map.ldif | ia060)
version: 1
dn: LEGACY_DRIFT_IA060,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: map
cn: map
EOF
