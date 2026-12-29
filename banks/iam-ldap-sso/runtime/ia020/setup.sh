#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/chat.ldif
# Directory Service LDIF entry (chat.ldif | ia020)
version: 1
dn: cn=old_entry,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: chat
cn: chat
EOF
