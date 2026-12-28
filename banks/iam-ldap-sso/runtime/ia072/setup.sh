#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/batch.conf
# Production configuration: batch.conf (kerberos-realm-config-batch- | ia072)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA072 = {
    kdc = kdc.batch.internal
  }
# End of managed configuration (ia072)
EOF
