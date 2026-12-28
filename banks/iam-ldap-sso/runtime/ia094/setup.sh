#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/etl.conf
# Production configuration: etl.conf (kerberos-realm-config-etl-kr | ia094)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA094 = {
    kdc = kdc.etl.internal
  }
# End of managed configuration (ia094)
EOF
