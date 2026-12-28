#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/kiosk.ldif
# Directory Service LDIF entry (kiosk.ldif | ia057)
version: 1
dn: LEGACY_DRIFT_IA057,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: kiosk
cn: kiosk
EOF
