#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/ci.conf
# Production configuration: ci.conf (kerberos-realm-config-ci-krb | ia083)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA083 = {
    kdc = kdc.ci.internal
  }
# End of managed configuration (ia083)
EOF
