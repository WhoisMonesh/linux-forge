#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/crm.ldif
# Directory Service LDIF entry (crm.ldif | ia025)
version: 1
dn: LEGACY_DRIFT_IA025,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: crm
cn: crm
EOF
