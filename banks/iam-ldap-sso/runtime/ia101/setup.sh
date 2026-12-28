#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/flow.conf
# Production configuration: flow.conf (kerberos-realm-config-flow-k | ia101)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA101 = {
    kdc = kdc.flow.internal
  }
# End of managed configuration (ia101)
EOF
