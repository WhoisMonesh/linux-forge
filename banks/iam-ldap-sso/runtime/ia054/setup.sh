#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/inv.ldif
# Directory Service LDIF entry (inv.ldif | ia054)
version: 1
dn: LEGACY_DRIFT_IA054,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: inv
cn: inv
EOF
