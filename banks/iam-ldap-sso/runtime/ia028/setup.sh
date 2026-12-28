#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/db.ldif
# Directory Service LDIF entry (db.ldif | ia028)
version: 1
dn: LEGACY_DRIFT_IA028,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: db
cn: db
EOF
