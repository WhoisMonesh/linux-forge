#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/git.ldif
# Directory Service LDIF entry (git.ldif | ia043)
version: 1
dn: LEGACY_DRIFT_IA043,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: git
cn: git
EOF
