#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/cert.conf
# Production configuration: cert.conf (sssd-domain-profile-cert-sss | ia143)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia143)
EOF
chmod 0644 /etc/sssd/conf.d/cert.conf
