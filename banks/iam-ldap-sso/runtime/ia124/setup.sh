#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/meta.conf
# Production configuration: meta.conf (kerberos-realm-config-meta-k | ia124)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA124 = {
    kdc = kdc.meta.internal
  }
# End of managed configuration (ia124)
EOF
