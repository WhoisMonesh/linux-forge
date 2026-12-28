#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/hook.conf
# Production configuration: hook.conf (kerberos-realm-config-hook-k | ia110)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA110 = {
    kdc = kdc.hook.internal
  }
# End of managed configuration (ia110)
EOF
