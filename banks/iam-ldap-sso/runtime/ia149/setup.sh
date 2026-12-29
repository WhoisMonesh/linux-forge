#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/crm.conf
# Production configuration: crm.conf (sssd-domain-profile-crm-sssd | ia149)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia149)
EOF
chmod 0644 /etc/sssd/conf.d/crm.conf
