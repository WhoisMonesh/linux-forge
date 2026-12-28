#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/ing.conf
# Production configuration: ing.conf (kerberos-realm-config-ing-kr | ia115)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA115 = {
    kdc = kdc.ing.internal
  }
# End of managed configuration (ia115)
EOF
