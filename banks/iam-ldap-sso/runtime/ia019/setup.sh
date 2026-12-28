#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/cert.ldif
# Directory Service LDIF entry (cert.ldif | ia019)
version: 1
dn: LEGACY_DRIFT_IA019,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: cert
cn: cert
EOF
