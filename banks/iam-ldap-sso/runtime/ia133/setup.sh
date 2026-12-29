#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/bak.conf
# Production configuration: bak.conf (sssd-domain-profile-bak-sssd | ia133)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia133)
EOF
chmod 0644 /etc/sssd/conf.d/bak.conf
