#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/fw.ldif
# Directory Service LDIF entry (fw.ldif | ia041)
version: 1
dn: LEGACY_DRIFT_IA041,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: fw
cn: fw
EOF
