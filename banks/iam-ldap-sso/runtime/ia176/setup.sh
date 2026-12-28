#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/img.conf
# Production configuration: img.conf (sssd-domain-profile-img-sssd | ia176)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia176
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia176)
EOF
chmod 0644 /etc/sssd/conf.d/img.conf
