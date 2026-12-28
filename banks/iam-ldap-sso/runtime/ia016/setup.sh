#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/calc.ldif
# Directory Service LDIF entry (calc.ldif | ia016)
version: 1
dn: LEGACY_DRIFT_IA016,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: calc
cn: calc
EOF
