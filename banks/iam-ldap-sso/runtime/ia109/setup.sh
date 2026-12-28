#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/ha.conf
# Production configuration: ha.conf (kerberos-realm-config-ha-krb | ia109)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA109 = {
    kdc = kdc.ha.internal
  }
# End of managed configuration (ia109)
EOF
