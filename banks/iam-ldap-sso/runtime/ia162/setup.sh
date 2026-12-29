#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/flag.conf
# Production configuration: flag.conf (sssd-domain-profile-flag-sss | ia162)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia162)
EOF
chmod 0644 /etc/sssd/conf.d/flag.conf
