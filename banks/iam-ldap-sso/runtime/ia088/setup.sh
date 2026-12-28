#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/cron.conf
# Production configuration: cron.conf (kerberos-realm-config-cron-k | ia088)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA088 = {
    kdc = kdc.cron.internal
  }
# End of managed configuration (ia088)
EOF
