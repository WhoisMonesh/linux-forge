#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/fed.ldif
# Directory Service LDIF entry (fed.ldif | ia035)
version: 1
dn: LEGACY_DRIFT_IA035,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: fed
cn: fed
EOF
