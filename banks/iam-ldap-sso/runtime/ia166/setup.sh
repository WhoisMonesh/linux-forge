#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/geo.conf
# Production configuration: geo.conf (sssd-domain-profile-geo-sssd | ia166)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia166)
EOF
chmod 0644 /etc/sssd/conf.d/geo.conf
