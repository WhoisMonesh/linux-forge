#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/log.ldif
# Directory Service LDIF entry (log.ldif | ia058)
version: 1
dn: LEGACY_DRIFT_IA058,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: log
cn: log
EOF
