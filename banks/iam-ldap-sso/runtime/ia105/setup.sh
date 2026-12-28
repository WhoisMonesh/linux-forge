#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/git.conf
# Production configuration: git.conf (kerberos-realm-config-git-kr | ia105)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA105 = {
    kdc = kdc.git.internal
  }
# End of managed configuration (ia105)
EOF
