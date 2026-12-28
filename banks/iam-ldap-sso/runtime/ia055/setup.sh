#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/job.ldif
# Directory Service LDIF entry (job.ldif | ia055)
version: 1
dn: LEGACY_DRIFT_IA055,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: job
cn: job
EOF
