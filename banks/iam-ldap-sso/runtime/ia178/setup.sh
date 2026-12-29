#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/inv.conf
# Production configuration: inv.conf (sssd-domain-profile-inv-sssd | ia178)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia178)
EOF
chmod 0644 /etc/sssd/conf.d/inv.conf
