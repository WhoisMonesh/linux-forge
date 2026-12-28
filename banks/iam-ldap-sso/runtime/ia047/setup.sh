#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/ha.ldif
# Directory Service LDIF entry (ha.ldif | ia047)
version: 1
dn: LEGACY_DRIFT_IA047,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: ha
cn: ha
EOF
