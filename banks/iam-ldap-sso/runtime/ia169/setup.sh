#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/grpc.conf
# Production configuration: grpc.conf (sssd-domain-profile-grpc-sss | ia169)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia169)
EOF
chmod 0644 /etc/sssd/conf.d/grpc.conf
