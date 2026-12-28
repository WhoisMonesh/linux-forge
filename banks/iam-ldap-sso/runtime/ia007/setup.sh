#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/auth.ldif
# Directory Service LDIF entry (auth.ldif | ia007)
version: 1
dn: LEGACY_DRIFT_IA007,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: auth
cn: auth
EOF
