#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/idx.conf
# Production configuration: idx.conf (kerberos-realm-config-idx-kr | ia113)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA113 = {
    kdc = kdc.idx.internal
  }
# End of managed configuration (ia113)
EOF
