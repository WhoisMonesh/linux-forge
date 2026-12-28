#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/data.conf
# Production configuration: data.conf (sssd-domain-profile-data-sss | ia151)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia151
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia151)
EOF
chmod 0644 /etc/sssd/conf.d/data.conf
