#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/hook.ldif
# Directory Service LDIF entry (hook.ldif | ia048)
version: 1
dn: LEGACY_DRIFT_IA048,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: hook
cn: hook
EOF
