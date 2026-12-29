#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/cdn.conf
# Production configuration: cdn.conf (sssd-domain-profile-cdn-sssd | ia142)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia142)
EOF
chmod 0644 /etc/sssd/conf.d/cdn.conf
