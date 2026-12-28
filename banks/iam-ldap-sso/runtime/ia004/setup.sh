#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/api.ldif
# Directory Service LDIF entry (api.ldif | ia004)
version: 1
dn: LEGACY_DRIFT_IA004,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: api
cn: api
EOF
