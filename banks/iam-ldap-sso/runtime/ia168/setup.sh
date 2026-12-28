#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/gql.conf
# Production configuration: gql.conf (sssd-domain-profile-gql-sssd | ia168)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia168
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia168)
EOF
chmod 0644 /etc/sssd/conf.d/gql.conf
