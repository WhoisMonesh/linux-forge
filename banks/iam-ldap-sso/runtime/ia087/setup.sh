#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/crm.conf
# Production configuration: crm.conf (kerberos-realm-config-crm-kr | ia087)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.crm.internal
  }
# End of managed configuration (ia087)
EOF
