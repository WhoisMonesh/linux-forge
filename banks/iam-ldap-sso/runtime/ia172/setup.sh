#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/hook.conf
# Production configuration: hook.conf (sssd-domain-profile-hook-sss | ia172)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia172
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia172)
EOF
chmod 0644 /etc/sssd/conf.d/hook.conf
