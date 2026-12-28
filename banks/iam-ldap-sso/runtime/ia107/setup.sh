#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/grpc.conf
# Production configuration: grpc.conf (kerberos-realm-config-grpc-k | ia107)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA107 = {
    kdc = kdc.grpc.internal
  }
# End of managed configuration (ia107)
EOF
