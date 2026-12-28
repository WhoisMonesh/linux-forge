#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/exp.conf
# Production configuration: exp.conf (sssd-domain-profile-exp-sssd | ia158)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia158
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia158)
EOF
chmod 0644 /etc/sssd/conf.d/exp.conf
