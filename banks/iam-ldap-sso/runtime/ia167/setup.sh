#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/git.conf
# Production configuration: git.conf (sssd-domain-profile-git-sssd | ia167)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia167
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia167)
EOF
chmod 0644 /etc/sssd/conf.d/git.conf
