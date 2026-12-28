#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/bill.conf
# Production configuration: bill.conf (kerberos-realm-config-bill-k | ia073)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA073 = {
    kdc = kdc.bill.internal
  }
# End of managed configuration (ia073)
EOF
