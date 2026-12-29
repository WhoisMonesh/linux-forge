#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/fin.conf
# Production configuration: fin.conf (kerberos-realm-config-fin-kr | ia099)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.fin.internal
  }
# End of managed configuration (ia099)
EOF
