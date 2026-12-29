#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/kiosk.conf
# Production configuration: kiosk.conf (kerberos-realm-config-kiosk- | ia119)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.kiosk.internal
  }
# End of managed configuration (ia119)
EOF
