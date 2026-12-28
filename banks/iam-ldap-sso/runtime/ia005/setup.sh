#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/app.ldif
# Directory Service LDIF entry (app.ldif | ia005)
version: 1
dn: LEGACY_DRIFT_IA005,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: app
cn: app
EOF
