#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/ing.ldif
# Directory Service LDIF entry (ing.ldif | ia053)
version: 1
dn: LEGACY_DRIFT_IA053,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: ing
cn: ing
EOF
