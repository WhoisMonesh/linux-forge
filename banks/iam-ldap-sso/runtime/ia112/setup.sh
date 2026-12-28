#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/iam.conf
# Production configuration: iam.conf (kerberos-realm-config-iam-kr | ia112)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA112 = {
    kdc = kdc.iam.internal
  }
# End of managed configuration (ia112)
EOF
