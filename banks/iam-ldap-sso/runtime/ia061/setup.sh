#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/mesh.ldif
# Directory Service LDIF entry (mesh.ldif | ia061)
version: 1
dn: LEGACY_DRIFT_IA061,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: mesh
cn: mesh
EOF
