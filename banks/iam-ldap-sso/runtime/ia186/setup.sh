#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/meta.conf
# Production configuration: meta.conf (sssd-domain-profile-meta-sss | ia186)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia186)
EOF
chmod 0644 /etc/sssd/conf.d/meta.conf
