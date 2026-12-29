#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/cron.conf
# Production configuration: cron.conf (sssd-domain-profile-cron-sss | ia150)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia150)
EOF
chmod 0644 /etc/sssd/conf.d/cron.conf
