#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/cli.conf
# Production configuration: cli.conf (kerberos-realm-config-cli-kr | ia084)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA084 = {
    kdc = kdc.cli.internal
  }
# End of managed configuration (ia084)
EOF
