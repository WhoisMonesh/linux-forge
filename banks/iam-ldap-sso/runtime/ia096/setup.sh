#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/exp.conf
# Production configuration: exp.conf (kerberos-realm-config-exp-kr | ia096)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA096 = {
    kdc = kdc.exp.internal
  }
# End of managed configuration (ia096)
EOF
