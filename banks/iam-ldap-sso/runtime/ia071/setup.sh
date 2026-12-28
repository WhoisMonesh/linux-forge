#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/bak.conf
# Production configuration: bak.conf (kerberos-realm-config-bak-kr | ia071)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA071 = {
    kdc = kdc.bak.internal
  }
# End of managed configuration (ia071)
EOF
