#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/acct.conf
# Production configuration: acct.conf (kerberos-realm-config-acct-k | ia063)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA063 = {
    kdc = kdc.acct.internal
  }
# End of managed configuration (ia063)
EOF
