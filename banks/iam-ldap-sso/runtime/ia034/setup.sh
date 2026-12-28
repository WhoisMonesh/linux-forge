#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/exp.ldif
# Directory Service LDIF entry (exp.ldif | ia034)
version: 1
dn: LEGACY_DRIFT_IA034,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: exp
cn: exp
EOF
