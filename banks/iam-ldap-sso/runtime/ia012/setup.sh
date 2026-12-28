#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/blob.ldif
# Directory Service LDIF entry (blob.ldif | ia012)
version: 1
dn: LEGACY_DRIFT_IA012,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: blob
cn: blob
EOF
