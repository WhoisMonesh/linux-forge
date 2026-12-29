#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/exp.conf
# Production configuration: exp.conf (sssd-domain-profile-exp-sssd | ia158)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia158)
EOF
chmod 0644 /etc/sssd/conf.d/exp.conf
