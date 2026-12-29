#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/ing.conf
# Production configuration: ing.conf (sssd-domain-profile-ing-sssd | ia177)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia177)
EOF
chmod 0644 /etc/sssd/conf.d/ing.conf
