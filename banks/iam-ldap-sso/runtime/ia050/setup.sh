#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/iam.ldif
# Directory Service LDIF entry (iam.ldif | ia050)
version: 1
dn: LEGACY_DRIFT_IA050,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: iam
cn: iam
EOF
