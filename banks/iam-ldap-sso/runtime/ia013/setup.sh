#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/boot.ldif
# Directory Service LDIF entry (boot.ldif | ia013)
version: 1
dn: LEGACY_DRIFT_IA013,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: boot
cn: boot
EOF
