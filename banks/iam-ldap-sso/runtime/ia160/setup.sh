#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/file.conf
# Production configuration: file.conf (sssd-domain-profile-file-sss | ia160)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia160)
EOF
chmod 0644 /etc/sssd/conf.d/file.conf
