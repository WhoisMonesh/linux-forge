#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/cli.ldif
# Directory Service LDIF entry (cli.ldif | ia022)
version: 1
dn: LEGACY_DRIFT_IA022,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: cli
cn: cli
EOF
