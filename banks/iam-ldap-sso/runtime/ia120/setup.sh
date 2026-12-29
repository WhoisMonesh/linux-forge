#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/log.conf
# Production configuration: log.conf (kerberos-realm-config-log-kr | ia120)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.log.internal
  }
# End of managed configuration (ia120)
EOF
