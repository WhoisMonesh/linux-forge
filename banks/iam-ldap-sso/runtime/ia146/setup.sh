#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/cli.conf
# Production configuration: cli.conf (sssd-domain-profile-cli-sssd | ia146)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia146)
EOF
chmod 0644 /etc/sssd/conf.d/cli.conf
