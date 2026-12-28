#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/auto.ldif
# Directory Service LDIF entry (auto.ldif | ia008)
version: 1
dn: LEGACY_DRIFT_IA008,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: auto
cn: auto
EOF
