#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/evt.conf
# Production configuration: evt.conf (kerberos-realm-config-evt-kr | ia095)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA095 = {
    kdc = kdc.evt.internal
  }
# End of managed configuration (ia095)
EOF
