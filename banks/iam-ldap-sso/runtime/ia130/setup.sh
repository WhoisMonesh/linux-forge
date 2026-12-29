#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/arch.conf
# Production configuration: arch.conf (sssd-domain-profile-arch-sss | ia130)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia130)
EOF
chmod 0644 /etc/sssd/conf.d/arch.conf
