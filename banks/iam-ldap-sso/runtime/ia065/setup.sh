#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/alert.conf
# Production configuration: alert.conf (kerberos-realm-config-alert- | ia065)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA065 = {
    kdc = kdc.alert.internal
  }
# End of managed configuration (ia065)
EOF
