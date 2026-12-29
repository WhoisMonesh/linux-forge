#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/app.conf
# Production configuration: app.conf (sssd-domain-profile-app-sssd | ia129)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia129)
EOF
chmod 0644 /etc/sssd/conf.d/app.conf
