#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/iam.conf
# Production configuration: iam.conf (sssd-domain-profile-iam-sssd | ia174)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia174
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia174)
EOF
chmod 0644 /etc/sssd/conf.d/iam.conf
