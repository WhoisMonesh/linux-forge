#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/gql.ldif
# Directory Service LDIF entry (gql.ldif | ia044)
version: 1
dn: LEGACY_DRIFT_IA044,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: gql
cn: gql
EOF
