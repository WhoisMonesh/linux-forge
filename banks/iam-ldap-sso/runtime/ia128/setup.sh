#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/api.conf
# Production configuration: api.conf (sssd-domain-profile-api-sssd | ia128)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia128)
EOF
chmod 0644 /etc/sssd/conf.d/api.conf
