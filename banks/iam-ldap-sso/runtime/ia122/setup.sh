#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/map.conf
# Production configuration: map.conf (kerberos-realm-config-map-kr | ia122)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.map.internal
  }
# End of managed configuration (ia122)
EOF
