#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/fed.conf
# Production configuration: fed.conf (kerberos-realm-config-fed-kr | ia097)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA097 = {
    kdc = kdc.fed.internal
  }
# End of managed configuration (ia097)
EOF
