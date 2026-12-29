#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/api.conf
# Production configuration: api.conf (kerberos-realm-config-api-kr | ia066)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.api.internal
  }
# End of managed configuration (ia066)
EOF
