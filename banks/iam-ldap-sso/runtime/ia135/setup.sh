#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/bill.conf
# Production configuration: bill.conf (sssd-domain-profile-bill-sss | ia135)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia135)
EOF
chmod 0644 /etc/sssd/conf.d/bill.conf
