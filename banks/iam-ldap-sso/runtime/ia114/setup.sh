#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/img.conf
# Production configuration: img.conf (kerberos-realm-config-img-kr | ia114)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA114 = {
    kdc = kdc.img.internal
  }
# End of managed configuration (ia114)
EOF
