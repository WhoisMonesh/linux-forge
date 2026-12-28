#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/cdn.ldif
# Directory Service LDIF entry (cdn.ldif | ia018)
version: 1
dn: LEGACY_DRIFT_IA018,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: cdn
cn: cdn
EOF
