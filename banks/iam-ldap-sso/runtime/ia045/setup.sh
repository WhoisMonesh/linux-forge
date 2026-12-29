#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/grpc.ldif
# Directory Service LDIF entry (grpc.ldif | ia045)
version: 1
dn: cn=old_entry,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: grpc
cn: grpc
EOF
