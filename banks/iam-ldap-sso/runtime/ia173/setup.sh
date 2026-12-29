#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/hr.conf
# Production configuration: hr.conf (sssd-domain-profile-hr-sssd | ia173)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia173)
EOF
chmod 0644 /etc/sssd/conf.d/hr.conf
