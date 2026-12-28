#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/docs.conf
# Production configuration: docs.conf (kerberos-realm-config-docs-k | ia092)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA092 = {
    kdc = kdc.docs.internal
  }
# End of managed configuration (ia092)
EOF
