#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/ha.conf
# Production configuration: ha.conf (sssd-domain-profile-ha-sssd | ia171)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia171)
EOF
chmod 0644 /etc/sssd/conf.d/ha.conf
