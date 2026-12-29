#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/fw.conf
# Production configuration: fw.conf (sssd-domain-profile-fw-sssd | ia165)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia165)
EOF
chmod 0644 /etc/sssd/conf.d/fw.conf
