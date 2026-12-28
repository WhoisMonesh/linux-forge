#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/hr.ldif
# Directory Service LDIF entry (hr.ldif | ia049)
version: 1
dn: LEGACY_DRIFT_IA049,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: hr
cn: hr
EOF
