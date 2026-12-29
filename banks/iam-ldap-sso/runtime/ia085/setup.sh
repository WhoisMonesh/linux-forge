#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/cms.conf
# Production configuration: cms.conf (kerberos-realm-config-cms-kr | ia085)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.cms.internal
  }
# End of managed configuration (ia085)
EOF
