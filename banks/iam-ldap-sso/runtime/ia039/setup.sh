#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/flow.ldif
# Directory Service LDIF entry (flow.ldif | ia039)
version: 1
dn: cn=old_entry,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: flow
cn: flow
EOF
