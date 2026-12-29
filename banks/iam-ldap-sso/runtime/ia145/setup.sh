#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/ci.conf
# Production configuration: ci.conf (sssd-domain-profile-ci-sssd | ia145)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia145)
EOF
chmod 0644 /etc/sssd/conf.d/ci.conf
