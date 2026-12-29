#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/log.conf
# Production configuration: log.conf (sssd-domain-profile-log-sssd | ia182)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia182)
EOF
chmod 0644 /etc/sssd/conf.d/log.conf
