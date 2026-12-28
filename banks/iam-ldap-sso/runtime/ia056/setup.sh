#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/key.ldif
# Directory Service LDIF entry (key.ldif | ia056)
version: 1
dn: LEGACY_DRIFT_IA056,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: key
cn: key
EOF
