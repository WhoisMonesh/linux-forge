#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/app.conf
# Production configuration: app.conf (kerberos-realm-config-app-kr | ia067)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.app.internal
  }
# End of managed configuration (ia067)
EOF
