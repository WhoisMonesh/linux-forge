#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/edge.ldif
# Directory Service LDIF entry (edge.ldif | ia031)
version: 1
dn: LEGACY_DRIFT_IA031,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: edge
cn: edge
EOF
