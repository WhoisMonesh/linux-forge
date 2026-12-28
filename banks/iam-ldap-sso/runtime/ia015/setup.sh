#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/cache.ldif
# Directory Service LDIF entry (cache.ldif | ia015)
version: 1
dn: LEGACY_DRIFT_IA015,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: cache
cn: cache
EOF
