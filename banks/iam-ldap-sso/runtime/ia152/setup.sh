#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/db.conf
# Production configuration: db.conf (sssd-domain-profile-db-sssd | ia152)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia152)
EOF
chmod 0644 /etc/sssd/conf.d/db.conf
