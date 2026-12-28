#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/ci.ldif
# Directory Service LDIF entry (ci.ldif | ia021)
version: 1
dn: LEGACY_DRIFT_IA021,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: ci
cn: ci
EOF
