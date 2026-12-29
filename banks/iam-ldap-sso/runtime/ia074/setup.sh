#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/blob.conf
# Production configuration: blob.conf (kerberos-realm-config-blob-k | ia074)
# Track: iam-ldap-sso | Environment: production
[realms]
  cn=old_entry = {
    kdc = kdc.blob.internal
  }
# End of managed configuration (ia074)
EOF
