#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/bus.conf
# Production configuration: bus.conf (sssd-domain-profile-bus-sssd | ia138)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia138)
EOF
chmod 0644 /etc/sssd/conf.d/bus.conf
