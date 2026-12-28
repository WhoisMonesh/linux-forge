#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/meta.ldif
# Directory Service LDIF entry (meta.ldif | ia062)
version: 1
dn: LEGACY_DRIFT_IA062,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: meta
cn: meta
EOF
