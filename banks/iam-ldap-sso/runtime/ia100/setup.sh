#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/flag.conf
# Production configuration: flag.conf (kerberos-realm-config-flag-k | ia100)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA100 = {
    kdc = kdc.flag.internal
  }
# End of managed configuration (ia100)
EOF
