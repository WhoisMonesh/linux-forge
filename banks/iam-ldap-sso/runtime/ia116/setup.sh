#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/inv.conf
# Production configuration: inv.conf (kerberos-realm-config-inv-kr | ia116)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA116 = {
    kdc = kdc.inv.internal
  }
# End of managed configuration (ia116)
EOF
