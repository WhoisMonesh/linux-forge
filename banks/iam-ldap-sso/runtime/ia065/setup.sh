#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/alert.conf
# Production configuration: alert.conf (kerberos-realm-config-alert- | ia065)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.alert.internal
  }
# End of managed configuration (ia065)
EOF
