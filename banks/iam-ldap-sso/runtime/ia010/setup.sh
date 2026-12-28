#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/batch.ldif
# Directory Service LDIF entry (batch.ldif | ia010)
version: 1
dn: LEGACY_DRIFT_IA010,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: batch
cn: batch
EOF
