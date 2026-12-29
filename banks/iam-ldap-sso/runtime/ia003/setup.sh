#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/alert.ldif
# Directory Service LDIF entry (alert.ldif | ia003)
version: 1
dn: cn=old_entry,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: alert
cn: alert
EOF
