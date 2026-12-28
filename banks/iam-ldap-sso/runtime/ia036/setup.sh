#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/file.ldif
# Directory Service LDIF entry (file.ldif | ia036)
version: 1
dn: LEGACY_DRIFT_IA036,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: file
cn: file
EOF
