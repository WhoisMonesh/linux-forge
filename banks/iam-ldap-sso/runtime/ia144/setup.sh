#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/chat.conf
# Production configuration: chat.conf (sssd-domain-profile-chat-sss | ia144)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia144
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia144)
EOF
chmod 0644 /etc/sssd/conf.d/chat.conf
