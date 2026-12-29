#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/fed.conf
# Production configuration: fed.conf (sssd-domain-profile-fed-sssd | ia159)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia159)
EOF
chmod 0644 /etc/sssd/conf.d/fed.conf
