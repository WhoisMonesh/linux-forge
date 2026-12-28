#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/idx.ldif
# Directory Service LDIF entry (idx.ldif | ia051)
version: 1
dn: LEGACY_DRIFT_IA051,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: idx
cn: idx
EOF
