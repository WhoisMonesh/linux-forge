#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/flag.ldif
# Directory Service LDIF entry (flag.ldif | ia038)
version: 1
dn: LEGACY_DRIFT_IA038,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: flag
cn: flag
EOF
