#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/idx.conf
# Production configuration: idx.conf (sssd-domain-profile-idx-sssd | ia175)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia175
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia175)
EOF
chmod 0644 /etc/sssd/conf.d/idx.conf
