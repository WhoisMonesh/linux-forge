#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/batch.conf
# Production configuration: batch.conf (sssd-domain-profile-batch-ss | ia134)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia134)
EOF
chmod 0644 /etc/sssd/conf.d/batch.conf
