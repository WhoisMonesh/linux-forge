#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/core.conf
# Production configuration: core.conf (kerberos-realm-config-core-k | ia086)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA086 = {
    kdc = kdc.core.internal
  }
# End of managed configuration (ia086)
EOF
