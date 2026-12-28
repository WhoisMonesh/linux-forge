#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/fw.conf
# Production configuration: fw.conf (kerberos-realm-config-fw-krb | ia103)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA103 = {
    kdc = kdc.fw.internal
  }
# End of managed configuration (ia103)
EOF
