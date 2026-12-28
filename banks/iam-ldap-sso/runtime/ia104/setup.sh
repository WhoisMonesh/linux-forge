#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/geo.conf
# Production configuration: geo.conf (kerberos-realm-config-geo-kr | ia104)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA104 = {
    kdc = kdc.geo.internal
  }
# End of managed configuration (ia104)
EOF
