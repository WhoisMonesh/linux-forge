#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/data.conf
# Production configuration: data.conf (kerberos-realm-config-data-k | ia089)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.data.internal
  }
# End of managed configuration (ia089)
EOF
