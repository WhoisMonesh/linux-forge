#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/boot.conf
# Production configuration: boot.conf (kerberos-realm-config-boot-k | ia075)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA075 = {
    kdc = kdc.boot.internal
  }
# End of managed configuration (ia075)
EOF
