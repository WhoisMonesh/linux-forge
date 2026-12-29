#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/blob.conf
# Production configuration: blob.conf (sssd-domain-profile-blob-sss | ia136)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia136)
EOF
chmod 0644 /etc/sssd/conf.d/blob.conf
