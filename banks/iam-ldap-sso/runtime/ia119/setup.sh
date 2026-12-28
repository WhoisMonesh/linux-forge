#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/kiosk.conf
# Production configuration: kiosk.conf (kerberos-realm-config-kiosk- | ia119)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA119 = {
    kdc = kdc.kiosk.internal
  }
# End of managed configuration (ia119)
EOF
