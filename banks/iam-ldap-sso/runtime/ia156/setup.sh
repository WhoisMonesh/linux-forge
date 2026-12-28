#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/etl.conf
# Production configuration: etl.conf (sssd-domain-profile-etl-sssd | ia156)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia156
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia156)
EOF
chmod 0644 /etc/sssd/conf.d/etl.conf
