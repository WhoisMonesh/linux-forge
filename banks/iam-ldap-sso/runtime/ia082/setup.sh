#!/usr/bin/env bash
mkdir -p /etc/krb5.conf.d
cat <<'EOF' > /etc/krb5.conf.d/chat.conf
# Production configuration: chat.conf (kerberos-realm-config-chat-k | ia082)
# Track: iam-ldap-sso | Environment: production
[realms]
  LEGACY_DRIFT_IA082 = {
    kdc = kdc.chat.internal
  }
# End of managed configuration (ia082)
EOF
