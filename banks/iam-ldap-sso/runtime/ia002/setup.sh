#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/adm.ldif
# Directory Service LDIF entry (adm.ldif | ia002)
version: 1
dn: LEGACY_DRIFT_IA002,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: adm
cn: adm
EOF
