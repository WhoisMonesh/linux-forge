#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/auto.conf
# Production configuration: auto.conf (kerberos-realm-config-auto-k | ia070)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.auto.internal
  }
# End of managed configuration (ia070)
EOF
