#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/cert.conf
# Production configuration: cert.conf (kerberos-realm-config-cert-k | ia081)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.cert.internal
  }
# End of managed configuration (ia081)
EOF
