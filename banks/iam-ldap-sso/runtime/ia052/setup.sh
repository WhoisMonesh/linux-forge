#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/img.ldif
# Directory Service LDIF entry (img.ldif | ia052)
version: 1
dn: cn=old_entry,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: img
cn: img
EOF
