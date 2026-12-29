#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/fin.conf
# Production configuration: fin.conf (sssd-domain-profile-fin-sssd | ia161)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia161)
EOF
chmod 0644 /etc/sssd/conf.d/fin.conf
