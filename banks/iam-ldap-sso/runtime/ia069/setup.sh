#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/auth.conf
# Production configuration: auth.conf (kerberos-realm-config-auth-k | ia069)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA069 = {
    kdc = kdc.auth.internal
  }
# End of managed configuration (ia069)
EOF
