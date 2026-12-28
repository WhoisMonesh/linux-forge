#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/mail.ldif
# Directory Service LDIF entry (mail.ldif | ia059)
version: 1
dn: LEGACY_DRIFT_IA059,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: mail
cn: mail
EOF
