#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/docs.conf
# Production configuration: docs.conf (sssd-domain-profile-docs-sss | ia154)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia154)
EOF
chmod 0644 /etc/sssd/conf.d/docs.conf
