#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/auto.conf
# Production configuration: auto.conf (sssd-domain-profile-auto-sss | ia132)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia132)
EOF
chmod 0644 /etc/sssd/conf.d/auto.conf
