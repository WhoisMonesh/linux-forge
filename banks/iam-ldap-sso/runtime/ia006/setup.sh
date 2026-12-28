#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/arch.ldif
# Directory Service LDIF entry (arch.ldif | ia006)
version: 1
dn: LEGACY_DRIFT_IA006,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: arch
cn: arch
EOF
