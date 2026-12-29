#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/auth.conf
# Production configuration: auth.conf (sssd-domain-profile-auth-sss | ia131)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia131)
EOF
chmod 0644 /etc/sssd/conf.d/auth.conf
