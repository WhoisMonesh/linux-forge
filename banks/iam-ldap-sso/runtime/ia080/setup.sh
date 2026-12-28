#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/cdn.conf
# Production configuration: cdn.conf (kerberos-realm-config-cdn-kr | ia080)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA080 = {
    kdc = kdc.cdn.internal
  }
# End of managed configuration (ia080)
EOF
