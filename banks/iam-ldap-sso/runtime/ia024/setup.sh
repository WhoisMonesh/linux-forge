#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/core.ldif
# Directory Service LDIF entry (core.ldif | ia024)
version: 1
dn: LEGACY_DRIFT_IA024,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: core
cn: core
EOF
