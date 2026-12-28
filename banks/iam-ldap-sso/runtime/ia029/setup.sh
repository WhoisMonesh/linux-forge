#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/dns.ldif
# Directory Service LDIF entry (dns.ldif | ia029)
version: 1
dn: LEGACY_DRIFT_IA029,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: dns
cn: dns
EOF
