#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/edge.conf
# Production configuration: edge.conf (kerberos-realm-config-edge-k | ia093)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.edge.internal
  }
# End of managed configuration (ia093)
EOF
