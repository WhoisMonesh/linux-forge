#!/usr/bin/env bash
mkdir -p /etc/ldap/ldif
cat <<'EOF' > /etc/ldap/ldif/form.ldif
# Directory Service LDIF entry (form.ldif | ia040)
version: 1
dn: LEGACY_DRIFT_IA040,dc=corp,dc=internal
objectClass: inetOrgPerson
uid: form
cn: form
EOF
