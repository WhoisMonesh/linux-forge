#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/cron.ldif
# Directory Service LDIF entry (cron.ldif | ia026)
version: 1
dn: LEGACY_DRIFT_IA026,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: cron
cn: cron
EOF
