#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/cms.ldif
# Directory Service LDIF entry (cms.ldif | ia023)
version: 1
dn: LEGACY_DRIFT_IA023,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: cms
cn: cms
EOF
