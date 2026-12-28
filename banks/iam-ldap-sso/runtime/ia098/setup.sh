#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/file.conf
# Production configuration: file.conf (kerberos-realm-config-file-k | ia098)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA098 = {
    kdc = kdc.file.internal
  }
# End of managed configuration (ia098)
EOF
