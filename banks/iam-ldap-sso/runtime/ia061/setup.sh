#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/mesh.ldif
# Directory Service LDIF entry (mesh.ldif | ia061)
version: 1
dn: cn=old_entry,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: mesh
cn: mesh
EOF
