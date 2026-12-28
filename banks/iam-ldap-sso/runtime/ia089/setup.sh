#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/data.conf
# Production configuration: data.conf (kerberos-realm-config-data-k | ia089)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA089 = {
    kdc = kdc.data.internal
  }
# End of managed configuration (ia089)
EOF
