#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/job.conf
# Production configuration: job.conf (sssd-domain-profile-job-sssd | ia179)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia179
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia179)
EOF
chmod 0644 /etc/sssd/conf.d/job.conf
