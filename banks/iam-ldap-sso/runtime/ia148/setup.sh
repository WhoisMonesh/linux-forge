#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/core.conf
# Production configuration: core.conf (sssd-domain-profile-core-sss | ia148)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia148)
EOF
chmod 0644 /etc/sssd/conf.d/core.conf
