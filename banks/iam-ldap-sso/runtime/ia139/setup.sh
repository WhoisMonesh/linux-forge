#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/cache.conf
# Production configuration: cache.conf (sssd-domain-profile-cache-ss | ia139)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia139)
EOF
chmod 0644 /etc/sssd/conf.d/cache.conf
