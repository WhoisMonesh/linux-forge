#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/boot.conf
# Production configuration: boot.conf (sssd-domain-profile-boot-sss | ia137)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia137
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia137)
EOF
chmod 0644 /etc/sssd/conf.d/boot.conf
