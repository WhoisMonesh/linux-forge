#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/mail.conf
# Production configuration: mail.conf (kerberos-realm-config-mail-k | ia121)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA121 = {
    kdc = kdc.mail.internal
  }
# End of managed configuration (ia121)
EOF
