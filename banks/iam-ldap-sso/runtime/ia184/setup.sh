#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/map.conf
# Production configuration: map.conf (sssd-domain-profile-map-sssd | ia184)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia184
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia184)
EOF
chmod 0644 /etc/sssd/conf.d/map.conf
