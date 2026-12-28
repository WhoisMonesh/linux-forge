#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/bus.conf
# Production configuration: bus.conf (kerberos-realm-config-bus-kr | ia076)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA076 = {
    kdc = kdc.bus.internal
  }
# End of managed configuration (ia076)
EOF
