#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/hr.conf
# Production configuration: hr.conf (kerberos-realm-config-hr-krb | ia111)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA111 = {
    kdc = kdc.hr.internal
  }
# End of managed configuration (ia111)
EOF
