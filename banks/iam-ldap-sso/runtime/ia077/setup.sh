#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/cache.conf
# Production configuration: cache.conf (kerberos-realm-config-cache- | ia077)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA077 = {
    kdc = kdc.cache.internal
  }
# End of managed configuration (ia077)
EOF
