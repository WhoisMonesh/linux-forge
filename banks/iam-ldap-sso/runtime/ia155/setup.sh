#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/edge.conf
# Production configuration: edge.conf (sssd-domain-profile-edge-sss | ia155)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia155
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia155)
EOF
chmod 0644 /etc/sssd/conf.d/edge.conf
