#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/flow.conf
# Production configuration: flow.conf (sssd-domain-profile-flow-sss | ia163)
# Track: iam-ldap-sso | Environment: production
legacy_group_ia163
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia163)
EOF
chmod 0644 /etc/sssd/conf.d/flow.conf
