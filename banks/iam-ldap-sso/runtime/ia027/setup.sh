#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/data.ldif
# Directory Service LDIF entry (data.ldif | ia027)
version: 1
dn: LEGACY_DRIFT_IA027,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: data
cn: data
EOF
