#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/docs.ldif
# Directory Service LDIF entry (docs.ldif | ia030)
version: 1
dn: LEGACY_DRIFT_IA030,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: docs
cn: docs
EOF
