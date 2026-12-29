#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/gw.conf
# Production configuration: gw.conf (kerberos-realm-config-gw-krb | ia108)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.gw.internal
  }
# End of managed configuration (ia108)
EOF
