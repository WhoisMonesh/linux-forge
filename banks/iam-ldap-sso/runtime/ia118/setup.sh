#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/key.conf
# Production configuration: key.conf (kerberos-realm-config-key-kr | ia118)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA118 = {
    kdc = kdc.key.internal
  }
# End of managed configuration (ia118)
EOF
