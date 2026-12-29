#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/acct.conf
# Production configuration: acct.conf (sssd-domain-profile-acct-sss | ia125)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia125)
EOF
chmod 0644 /etc/sssd/conf.d/acct.conf
