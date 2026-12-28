#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/etl.ldif
# Directory Service LDIF entry (etl.ldif | ia032)
version: 1
dn: LEGACY_DRIFT_IA032,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: etl
cn: etl
EOF
