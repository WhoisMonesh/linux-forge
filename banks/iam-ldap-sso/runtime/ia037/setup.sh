#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/fin.ldif
# Directory Service LDIF entry (fin.ldif | ia037)
version: 1
dn: LEGACY_DRIFT_IA037,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: fin
cn: fin
EOF
