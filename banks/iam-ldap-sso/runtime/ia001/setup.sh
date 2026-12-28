#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/acct.ldif
# Directory Service LDIF entry (acct.ldif | ia001)
version: 1
dn: LEGACY_DRIFT_IA001,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: acct
cn: acct
EOF
