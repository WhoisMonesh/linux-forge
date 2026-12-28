#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/arch.conf
# Production configuration: arch.conf (kerberos-realm-config-arch-k | ia068)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA068 = {
    kdc = kdc.arch.internal
  }
# End of managed configuration (ia068)
EOF
