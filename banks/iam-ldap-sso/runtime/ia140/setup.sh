#!/usr/bin/env bash
mkdir -p /etc/sssd/conf.d
cat <<'EOF' > /etc/sssd/conf.d/calc.conf
# Production configuration: calc.conf (sssd-domain-profile-calc-sss | ia140)
# Track: iam-ldap-sso | Environment: production
unassigned_inv_group
id_provider = ldap
auth_provider = krb5
# End of managed configuration (ia140)
EOF
chmod 0644 /etc/sssd/conf.d/calc.conf
