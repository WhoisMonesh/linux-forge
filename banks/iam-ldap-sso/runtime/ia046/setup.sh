#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/gw.ldif
# Directory Service LDIF entry (gw.ldif | ia046)
version: 1
dn: LEGACY_DRIFT_IA046,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: gw
cn: gw
EOF
