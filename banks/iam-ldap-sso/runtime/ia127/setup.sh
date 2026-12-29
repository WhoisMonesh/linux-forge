#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/alert.conf
# Production configuration: alert.conf (sssd-domain-profile-alert-ss | ia127)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia127)
EOF
chmod 0644 /etc/sssd/conf.d/alert.conf
