#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/gql.conf
# Production configuration: gql.conf (kerberos-realm-config-gql-kr | ia106)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA106 = {
    kdc = kdc.gql.internal
  }
# End of managed configuration (ia106)
EOF
